# Contribute to the board game challenge tracker

This guide describes how changes move from your computer to the `main` branch. The
`main` branch always holds a printable, tested version of the design.

## Name your branch

Create a branch for each change. Name the branch with a prefix that describes the type
of change, followed by a short description in lowercase words separated by hyphens.

The following table lists the branch prefixes:

| Prefix | Use for | Example |
| --- | --- | --- |
| `feature/` | New parts, sizes, or options | `feature/7x7-preset` |
| `fix/` | Fit, tolerance, or geometry corrections | `fix/meeple-pocket-clearance` |
| `docs/` | Changes to the README or other guides | `docs/assembly-photos` |
| `chore/` | Build script, repository settings, and other maintenance | `chore/update-build-script` |

## Make a change

1.  Update your local `main` branch:

    ```shell
    $ git switch main
    $ git pull
    ```

2.  Create a branch for your change:

    ```shell
    $ git switch -c fix/meeple-pocket-clearance
    ```

3.  Edit the files. If you change the `tracker.scad` or `tracker.json` file, rebuild
    the STL files and previews so that they match the source:

    ```shell
    $ ./build.sh
    ```

4.  Commit the source files and the rebuilt files together. Write a commit message in
    the imperative mood, for example, `Increase meeple pocket clearance to 0.35 mm`.

    ```shell
    $ git add -A
    $ git commit -m "Increase meeple pocket clearance to 0.35 mm"
    ```

5.  Push the branch and open a pull request:

    ```shell
    $ git push -u origin fix/meeple-pocket-clearance
    $ gh pr create --fill
    ```

## Merge a pull request

Before you merge, confirm the following:

* [ ] The STL files and previews were rebuilt with `build.sh` after the last source
      change.
* [ ] Each changed part still fits the 250 × 210 mm bed of the Prusa MK4S.
* [ ] The README reflects any changed dimensions, parameters, or steps.
* [ ] Fit changes were checked with a printed test coupon.

To merge, squash the pull request into a single commit on `main`:

```shell
$ gh pr merge --squash --delete-branch
```

The repository deletes merged branches on GitHub automatically. The `--delete-branch`
flag also deletes your local copy of the branch and switches you back to `main`.

## Write documentation

Documentation follows the
[Google developer documentation style guide](https://developers.google.com/style).
