# Release checklist

1. Supply the publisher identity, the final public GitHub repository URL, and support ownership. Replace pending homepage and documentation values in `metadata.yaml` with real URLs. Confirm the neutral art renders in GTM.
2. Complete the clean-container and Ads Manager checks in [Testing](testing.md) with a Web Pixel verified to have advanced matching disabled. Recheck current SDK documentation before release.
3. The publisher reviews and accepts Gallery terms in the Template Editor if they agree. Export the reviewed template. Keep exactly one root `template.tpl`, its categories, and the verbatim Apache license.
4. Commit the final template, then copy the actual commit using `git rev-parse HEAD`. Add that SHA as the newest `versions` entry in `metadata.yaml`, preserving existing entries, and commit metadata separately.
5. When approved for public release, create the public GitHub repository, enable Issues, add its URL as the local remote, then push `main`. Confirm `template.tpl`, `metadata.yaml`, and `LICENSE` appear at the root and the version SHA is reachable.
6. Sign in to [Community Template Gallery](https://tagmanager.google.com/gallery). Open **More → Submit Template**, enter the repository URL, and submit. Wait for Google review.
7. For future versions, run the test matrix, commit the release export, then add its real SHA and change notes to metadata. Preserve earlier entries.

Publisher URLs, terms acceptance, clean GTM verification, and Ads Manager verification remain release blockers.
