HTMLTEST?=htmltest
HTMLTEST_ARGS?=--skip-external

.PHONY: check-links
check-links:
	$(HTMLTEST) $(HTMLTEST_ARGS)
