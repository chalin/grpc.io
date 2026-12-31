# gRPC website

The [grpc.io][] site, built using [Hugo][] and hosted on [Netlify][].

## Build prerequisites

Use the [Node.js LTS][LTS release] version in `.nvmrc`. With [nvm][], run
these commands from a fresh clone:

```console
$ nvm install
```

## Setup

Initialize the [Docsy][] submodule, install the locked packages and set up
Hugo. Repeat after updating the checkout. If your clone still has the old
gRPC theme fork under `themes/docsy`, use a fresh clone.

```console
$ git submodule update --init --depth 1 -- themes/docsy
$ npm ci
$ npm run setup
```

Package installation runs without lifecycle scripts. The explicit setup step
installs the theme's runtime dependencies and checks the Hugo download against
the release checksum.

## Build the site

Run the following command to have Hugo generate the site files:

```console
$ npm run build
```

You'll find the generated site files in the `public` folder.

## Serve the site locally

To serve the site at [localhost:8888][], run the following command. The local
Hugo server doesn't apply Netlify redirects.

```console
$ npm run serve
```

## Setup Google Analytics (GA) and Google Tag Manager (GTM)

1. **Google Analytics (GA):**
   - Follow the [GA setup guide](https://support.google.com/analytics/answer/9304153) to create your account, property, and data stream.
   - Update `config.yaml` with your GA Measurement ID:

   ```yaml
   services:
     googleAnalytics:
       id: "G-XXXXXXXXXX" # Replace with your GA Measurement ID
   ```
    Verify GA setup using real-time reports to ensure data from your website is being tracked.
  
2. **Google Tag Manager (GTM):**
   - Follow the [GTM setup guide](https://developers.google.com/tag-platform/tag-manager/web) to create your account and container.
   - Update `config.yaml` with your GTM ID:

   ```yaml
   params:
     gtmID: "GTM-XXXXXXXX" # Replace with your GTM ID
   ```
    Check GTM setup using Preview mode and verify that Tag Assistant displays "Connected" for your website URL.
   
Build the site by setting Hugo environment to production to make sure GA and GTM work.
```console
$ npm run serve -- --environment production
```

## Site deploys and PR previews

If you submit a PR, Netlify will create a [deploy preview][] so that you can
review your changes. Once your PR is merged, Netlify deploys the updated site to
the production server.

> **Note**: PR previews include _draft pages_, but production builds do not.

To see deploy logs and more, visit project's [dashboard][] -- Netlify login
required.

## Check links

With `make` and [htmltest][] on your path, build and check the site's
**internal** links:

```console
$ npm test
```

Netlify runs the same link checker through Go at the version pinned in
`netlify.toml`. The build no longer downloads and runs an installer when
`htmltest` is missing.

You can check all links (internal and external) as well:

```console
$ npm run check-links:all
```

## Contribute

We welcome issues and PRs! For details, see [Contribute][].

For blog posts, put all authors in the `author` front matter field as a single
Markdown string. For an example, see [Kotlin, meet gRPC][].

[Contribute]: https://grpc.io/community/#contribute
[dashboard]: https://app.netlify.com/teams/grpc/overview
[deploy preview]: https://www.netlify.com/blog/2016/07/20/introducing-deploy-previews-in-netlify/
[Docsy]: https://www.docsy.dev
[grpc.io]: https://grpc.io
[htmltest]: https://github.com/wjdp/htmltest
[Hugo]: https://gohugo.io
[Kotlin, meet gRPC]: content/en/blog/kotlin-meet-grpc.md
[localhost:8888]: http://localhost:8888
[LTS release]: https://nodejs.org/en/about/releases/
[Netlify]: https://netlify.com
[nvm]: https://github.com/nvm-sh/nvm/blob/master/README.md#installing-and-updating
