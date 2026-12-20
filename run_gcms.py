import sys

if __name__ == "__main__":
    if "--selftest" in sys.argv:
        from gcms.selftest import main_selftest
        sys.exit(main_selftest(sys.argv))
    from gcms.ui.main import main
    sys.exit(main())
