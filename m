Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273018;
	b=E7K8Po1idig1yyglnA/jZ+c2/R3W30gubCrR6B1rH/5y3QCuT3RD4eQTrjEDjYGKI89H
	 3TCc/Ql53fs3Rt8r5MUo9AeHuDDSuz6YlLQznxY3KXzOJniaDFvwCBs6sDNxPxn+YqW4R
	 jMWHPaJB0yjAy9ekFOjpG6KGzFrZDJidgDsYU/ccVulFuFL6iCBikRZq13rtHx19nW/LY
	 ZbImYIolGNYczzXu8zyfOlR1dIi8EPlsbVrcXd3Kcqf+eNfIePpSgAcSoNCtnC+6JcLFj
	 AGjauKHWM1+QhOa0AteFVHeC7QVOoE3eM+lr/AoEe0Z6VK1KI3UaTR0p1PDGGCwPEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gywPB5ihMJ9c2eP4HS0nIPFmBeML6/6aEX+dZ24iwLo=;
	b=Srid9PER0VySM2JkTCd5JbPod0VmhFRqHPtqj8fjnzReoZtY+7etTpLgx1ZfcOPotk7g
	 ULH7qgEBC+sIxikG0ZmbCj0YiF8IvaXE3FKtCkWF/QW2+8sCglswTahO1vy0xKlPqBcgf
	 /p3PDKjbG8EpyTii1qPUJQWX3pmvcN/E3rgjXZUpGECatHQ4QNXkVCrkY5V1W70xYsKRL
	 Y8zogDIipp3iroYk0H+jrU3w9herIA0JnrYa0Pf6/74oD/FQclfRInV5kqhQSCBOXma1/
	 yRkDl1uHEU8dDoGmLY+/6aYHAVfU2/DhWNd+4m0W8XEuVtgIBaPRuHdCIUl6ATkKm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aFJBWMN7;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D64606A329
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 18:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D64606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aFJBWMN7
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6df538053fcso3097885eaf.3
        for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 10:30:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273017; x=1797877817; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gywPB5ihMJ9c2eP4HS0nIPFmBeML6/6aEX+dZ24iwLo=;
        b=aFJBWMN7/RWSrMiAZsKn+KA9CKTbayibd+PStN0auaes4D8JD0i57Dxtj7k7ZNqmWN
         fVMn1qG73atG06mHMdeZ9UXg0FoRy+/tN9FqUQRxyJM7/jv6yrbKfCs904jsUCuYytHD
         kqrLrYU4A2MaL2S/uLNaF4wv2SySLL+lEt67d1TWxkwj+Qi7x874QwLdpOR9LMhTwH8Y
         tl6/PzjxZ64Ex/jiwsAs7int/2LHXfvM6eAPUx/CfAxAXyvGT/7N5ebIn1OMPjcCGJff
         B5CpUtqGGgx0G+EJDXKiZ7zf2L07ZCpdtQhdiGxcfI5IEJIAckGGa2TtmfRUu5Aoj1Tg
         2YiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273017; x=1797877817;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gywPB5ihMJ9c2eP4HS0nIPFmBeML6/6aEX+dZ24iwLo=;
        b=beu3XR/sFYngizVsNQbzUT1FdBH+XZFacnLE1lU2BtWgYgeKFKpqxQV5oml9STmfxg
         L7LaxmI0kq6BA49PSzJj7aRDubHTNLthLk9iwIfbgt1PBz9LkiPNmliE4qm0vEXNGq2r
         7CLYg364LpUJ6jajv0fvTSekk1Zs6PsAQvCDTHpCXI8rDCOJAYxxOA5xm95Z+tHa2wZ1
         cMbMki6RrGR7VE3vUs9T5W/SYy2tSVbN02o3h23TgoefPcwoZc8XW1Xr6LNY3h85+ygP
         Mj1PPTZPhYBzJM6zqyjYotgyE0LdgfocWjlC+PDihOGz+FgA0/n2j+h4mzWEc1zOIVPm
         q4Nw==
X-Forwarded-Encrypted: i=1; AL+hErFnsR+1v8SkMzDa30BXRlfZC0VvOpDqAmVyrPxJnlI251ekW/yeMHE7EXau6IGjvqIvWWVarxGfjP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9sIS5eZlL89DSnZ4hjBQOSmIU15GzO3OjhVOphvUJDQU0BTNy
	lJ+Hvom4XyEgFvHFb3ljSTKuD54ihfoAKn/Q067GmuMNNf+5mtTVGjEeOHr+ZaPr0tci+z6xp9M
	1dSV8Ll7/EpSSGw==
X-Received: from jabgz17.prod.google.com ([2002:a05:6638:6b11:b0:61b:4440:6db8])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0c:b0:71b:7929:cb62 with SMTP id 006d021491bc7-71c5fc1646bmr6835622eaf.27.1797273016742;
 Mon, 14 Dec 2026 10:30:16 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:19 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-1-dmatlack@google.com>
Subject: [PATCH v2 00/18] selftests/liveupdate: Add PCI Live Update selftests
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

This series can be found on GitHub:

  https://github.com/dmatlack/linux/tree/liveupdate/pci/base/selftests/v2

This series adds selftests for the PCI core support for Live Update,
which is now in liveupdate.git's next branch [1]. Each test preserves a
PCI device across a Live Update in a QEMU VM and checks that the PCI
core keeps the device, and every bridge above it, running: same BDF and
bus numbers, Bus Master Enable left set, and ARI Forwarding Enable and
ACS controls adopted from the previous kernel. The tests run on x86_64
(q35), arm64 (virt) and riscv64 (virt) as part of
tools/testing/selftests/liveupdate/run-vmtests.sh.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git/log/?h=next

Why PCI-specific tests?
-----------------------

The PCI core support for Live Update is also exercised by the VFIO
selftests in the VFIO Live Update series [2]
(vfio_pci_liveupdate_uapi_test and vfio_pci_liveupdate_kexec_test).
Those tests check that VFIO works across a Live Update. These tests
check that the PCI core does, and both are needed.

[2] https://lore.kernel.org/kvm/20261102153656.1431701-1-vipinsh@google.com/

In the short term:

  - The PCI core support is queued in liveupdate.git ahead of the
    drivers that use it. These tests let it be tested in-tree, and by
    anyone reviewing or changing it, without the rest of the VFIO and
    iommufd Live Update support.

  - Changes to the PCI core need fast, focused feedback. These tests run
    on x86_64, arm64 and riscv64 in a few minutes, without any host
    hardware, IOMMU setup, or VFIO userspace.

In the long term:

  - The guarantees for preserved devices belong to the PCI core, not to
    any one driver: a preserved device and the bridges above it keep
    their bus numbers, Bus Master Enable, ARI Forwarding Enable and ACS
    controls. VFIO is only the first user of the PCI Live Update APIs,
    and the guarantees must hold for every driver that preserves a
    device. They should be tested at the layer that provides them, with
    a driver that does nothing but call those APIs.

  - Driver tests cannot isolate the PCI core. A failure could be in the
    driver, iommufd, LUO, or the PCI core, and a pass only shows that
    the driver did not notice a problem. A driver might even hide one,
    e.g. by reprogramming the device after it is retrieved.

  - The cases that matter to the PCI core depend on the topology and on
    the next kernel's configuration, not on the device: endpoints on the
    root bus or below root ports and switches, bridges shared with
    non-preserved devices, and command lines that would renumber buses
    or change ARI and ACS. Driver tests run on whatever hardware is at
    hand, whereas these tests build each topology and configuration in
    QEMU.

  - Checking the end state is not enough. A device that loses Bus
    Master Enable or gets reset partway through the Live Update can look
    fine afterwards, but its DMA was interrupted. Tracing every config
    write in QEMU catches these transient disruptions.

  - The PCI core support will grow (e.g. preserving BARs and bridge
    windows for P2PDMA, and preserving VFs), and changes to enumeration,
    resource assignment, ACS, ARI, or the shutdown path can break Live
    Update without touching drivers/pci/liveupdate.c. These tests give
    PCI developers regression tests to run, and to extend with each new
    guarantee.

Series Overview
---------------

  1. Export liveupdate_register_file_handler() and
     liveupdate_unregister_file_handler() so that the test driver can be
     built as a module. This patch is also part of the VFIO [2] and
     IOMMU [3] Live Update series (patch 1).

  2. Fix vmtest.sh to report skipped tests to run-vmtests.sh as skipped
     rather than passed (patch 2).

  3. Make the liveupdate selftests Makefile build objects in $(OUTPUT)
     rather than the source directory, and add a NOLIBC=1 mode that
     builds the kexec tests and vmtest.sh's init process as static
     binaries against nolibc. Use it to build vmtest.sh's binaries, so
     that the Makefile is the only description of how the tests are
     built (patches 3-5).

  4. Extend vmtest.sh so that tests can be described by a
     <test>.vmtest.sh file, which can set the test binary and its
     arguments, kernel modules to build and load, extra QEMU arguments,
     separate command lines for each kernel, and a host-side check to
     run after the test passes in the VM. Make run-vmtests.sh run every
     test defined in a subdirectory (patches 6-9).

  5. Add a test-only driver, luo_pci_test_driver.ko, that binds to
     devices through driver_override and hands out files that can be
     preserved in a Live Update session. It lives in
     tools/testing/selftests/liveupdate/modules/ and is built through
     TEST_GEN_MODS_DIR (patch 10).

  6. Add the test binary and the first test, which preserves an IGB
     endpoint below a root port and binds another (the control) to the
     test driver without preserving it. Add the Kconfig options that
     the PCI tests need to the Live Update selftests' config files
     (patch 11).

  7. Trace PCI config writes in QEMU and check that none of them
     disrupts a preserved device or a bridge above it between the end of
     stage 1 and the end of stage 2. As a positive control, the trace
     must show Bus Master Enable getting cleared on the control endpoint
     during kexec (patch 12).

  8. Add tests with an endpoint on the root bus and below a switch, one
     per patch (patches 13-14).

  9. Add tests that boot the next kernel with a configuration that would
     change preserved devices if the PCI core did not adopt their state,
     one per patch: pci=assign-busses, pci=hpbussize=16, pci=noari in
     the first kernel only, and different pci=config_acs= in each
     kernel. The ARI and ACS tests also check that the bridge above the
     control endpoint does change, i.e. that the command line takes
     effect (patches 15-18).

[3] https://lore.kernel.org/linux-iommu/20261123044949.3610702-1-skhawaja@google.com/

Building
--------

  make -C tools/testing/selftests/liveupdate

builds the PCI test binary and the test driver along with the other
Live Update tests. Like other selftests modules, the test driver is
built against the running kernel by default, or against the kernel
build directory given with KDIR=.

Merge Plan
----------

This series applies on top of liveupdate.git's next branch [1], which
has the PCI core support for Live Update that these tests exercise. It
should be merged through liveupdate.git, the tree for PCI LIVE UPDATE in
MAINTAINERS.

Patch 1 is also part of the VFIO [2] and IOMMU [3] Live Update series.
It can be dropped from whichever series is merged second.

Testing
-------

All tests pass on x86_64, arm64 and riscv64 with run-vmtests.sh, along
with the existing LUO tests. assign_busses is skipped on arm64 and
riscv64, since pci=assign-busses only exists on x86, and QEMU's virt
machine leaves bus numbers to the kernel there anyway:

  SUMMARY: PASS=31 SKIP=2 FAIL=0

Every patch builds without warnings with and without NOLIBC=1, and the
test driver builds and installs from patch 10 onwards.

To check that the tests detect breakage, they were also run against
deliberately broken kernels:

  - Clearing Bus Master Enable on preserved devices during kexec makes
    pci/root_port fail on all three architectures, both in the next
    kernel and in the trace check.

  - Not preserving bus numbers in the next kernel makes pci/switch fail
    on arm64 and riscv64, and pci/assign_busses and pci/hpbussize fail
    on x86_64. The root port's bus numbers end up cleared, which both
    the next kernel and the trace check catch.

Future Work
-----------

Please see the PCI core Live Update Roadmap:

  https://lore.kernel.org/linux-pci/20261001232133.560284-1-dmatlack@google.com/

The plan is to extend these tests as new PCI core support for Live
Update lands, e.g. checking that BARs and bridge windows are preserved
once the PCI core preserves them. Testing that a device can keep
performing DMA throughout a Live Update is left to the VFIO selftests,
which exercise that path with a real driver.

Changelog
---------

v2:
 - Rebase onto the latest liveupdate.git next branch.
 - Bind the test driver to devices with driver_override instead of an
   ID table matching IGB devices.
 - Rename the pci_vmtest_lib.sh helpers to say what they do, and add
   pci_vmtest_expect_control_changes().
 - Clarify the bus number checks and other commit messages and
   comments.
 - Build the NOLIBC=1 binaries with -fno-stack-protector (Pasha).
 - Remove vmtest.sh's build output first so a workspace can be reused
   for another architecture (Pasha).
 - Add a Fixes tag to patch 2.
 - Collect Pasha's Reviewed-by and Acked-by tags.

v1: https://lore.kernel.org/linux-pci/20261202003955.3607156-1-dmatlack@google.com/


David Matlack (17):
  selftests/liveupdate: Exit with KSFT_SKIP when vmtest.sh skips a test
  selftests/liveupdate: Build objects in $(OUTPUT)
  selftests/liveupdate: Support building the kexec tests against nolibc
  selftests/liveupdate: Build vmtest.sh's binaries with the Makefile
  selftests/liveupdate: Support test definitions in vmtest.sh
  selftests/liveupdate: Support kernel modules in vmtest.sh
  selftests/liveupdate: Support a different command line for each kernel
  selftests/liveupdate: Run tests in subdirectories from run-vmtests.sh
  selftests/liveupdate: Add a test driver for PCI Live Update
  selftests/liveupdate: pci: Add a test with an endpoint below a root
    port
  selftests/liveupdate: pci: Check PCI config writes with QEMU tracing
  selftests/liveupdate: pci: Add a test with an endpoint on the root bus
  selftests/liveupdate: pci: Add a test with an endpoint below a switch
  selftests/liveupdate: pci: Test bus numbers with pci=assign-busses
  selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
  selftests/liveupdate: pci: Test ARI Forwarding with pci=noari
  selftests/liveupdate: pci: Test ACS with pci=config_acs

Vipin Sharma (1):
  liveupdate: Export symbols needed by modules

 MAINTAINERS                                   |   2 +
 kernel/liveupdate/luo_file.c                  |   2 +
 tools/testing/selftests/liveupdate/.gitignore |   4 +
 tools/testing/selftests/liveupdate/Makefile   |  25 +-
 tools/testing/selftests/liveupdate/config     |   4 +
 .../selftests/liveupdate/config.aarch64       |   1 +
 .../selftests/liveupdate/config.riscv64       |   1 +
 tools/testing/selftests/liveupdate/init.c     |  86 +-
 .../selftests/liveupdate/modules/Makefile     |  20 +
 .../liveupdate/modules/luo_pci_test_driver.c  | 278 ++++++
 .../selftests/liveupdate/pci/acs.vmtest.sh    |  14 +
 .../liveupdate/pci/assign_busses.vmtest.sh    |  16 +
 .../liveupdate/pci/check_cfg_trace.py         | 239 +++++
 .../liveupdate/pci/hpbussize.vmtest.sh        |  17 +
 .../selftests/liveupdate/pci/luo_pci_test.c   | 845 ++++++++++++++++++
 .../liveupdate/pci/luo_pci_test_driver.h      |  53 ++
 .../selftests/liveupdate/pci/noari.vmtest.sh  |  13 +
 .../liveupdate/pci/pci_vmtest_lib.sh          | 121 +++
 .../liveupdate/pci/root_bus.vmtest.sh         |  13 +
 .../liveupdate/pci/root_port.vmtest.sh        |   7 +
 .../selftests/liveupdate/pci/switch.vmtest.sh |   8 +
 .../selftests/liveupdate/run-vmtests.sh       |   9 +-
 tools/testing/selftests/liveupdate/vmtest.sh  | 130 ++-
 23 files changed, 1866 insertions(+), 42 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/modules/Makefile
 create mode 100644 tools/testing/selftests/liveupdate/modules/luo_pci_test_driver.c
 create mode 100644 tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
 create mode 100644 tools/testing/selftests/liveupdate/pci/assign_busses.vmtest.sh
 create mode 100755 tools/testing/selftests/liveupdate/pci/check_cfg_trace.py
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
 create mode 100644 tools/testing/selftests/liveupdate/pci/luo_pci_test.c
 create mode 100644 tools/testing/selftests/liveupdate/pci/luo_pci_test_driver.h
 create mode 100644 tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
 create mode 100644 tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_port.vmtest.sh
 create mode 100644 tools/testing/selftests/liveupdate/pci/switch.vmtest.sh


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.56.1.987.g2ec0ab4260-goog

