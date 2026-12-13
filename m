Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185288;
	b=iLbA7kP6uvu4d/qWqxuSHV9ZOVsKwSRNzrDxhdMeV0LBWeYTvyR4jql8c2O0A2a4cf2+
	 Nt2whU1VHJuXB/zp8XLviu46jWntNgsZq0n8icQxgaWXUNgIbDxi1waO8HQpMozUV2a8x
	 XYnO4jZjo3+VQQXXHBeGNlQw+CsxaOzuvjkc/rcSvKsit38lgCu0aQOblQaakF7oKp3Gc
	 W5Yuj+rTrEwBDNtUIczFPAxCn4vxNiCuNZxa7wN4DAKwX5r/ju2xsvKyztM9j+fDsp8A9
	 yV26+LoMiCzbHp8e2w9UrstI/uZTCgHTzBlfwwDPcDuh4XG8aeWdArnZwaQPbd8a/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185288;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cMJEqOGmFWL+WI4oKgK1+ghKcD6yP8lpQchuXXr44Hw=;
	b=o4b7mZBBOePCrxlhb8pW0yv2MNwpWqvHnKS4MImwErnY12CbC3tkFTO+oetLf+B9U7+N
	 QO2Nn9trIl31Jctc2KDKQFfayQR/GaG5VgXmMdWAFp+eaiIdiGZCzFP1GYj44BznOwWQP
	 EnQhuHhiQEkmvVBcni5SvcSYOL+kBEJ/Q99q9SPdkOw4V16JMLp/mALzeobmPUycTldgJ
	 qR1Cp9dmUphmFHAv5LYF7XatV/CrG78WsLiP7nYrV0a+WnVR4+VkqhCRzQvTA6Gd0KqD3
	 JJl86CxUwx505+YZVP8uAXC4KXxw+zsocWqaH9ipOtZBf0xMgdOPBo+bKg7mA2TDNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVsgNveC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A0E606A329;
	Sun, 13 Dec 2026 18:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVsgNveC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05F31F00936;
	Sun, 13 Dec 2026 18:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185287;
	bh=cMJEqOGmFWL+WI4oKgK1+ghKcD6yP8lpQchuXXr44Hw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mVsgNveCl4rZAJw0kIS1loX4hAugLrGMQLyfckWP2zC+AHGvlvVkdmNMW5y4iFmaq
	 s1klp1ha133ILoaUlugJea+dDCV8Hq8YRBsvF7WyKjzE6w53VPnqwQB8a/wIf0mcGg
	 BPpLRchYuWZtrlOXWCjApv40+QSlQGm4mXQ7QovbCpOXpjTUHoh6L+1fezWMqVp2af
	 v1R302z0V2cshq2tozuNcowT2TJ1cfbhp1qfVUdpMe1wOmowpZVMoU34dq8kOxLzN2
	 4j6AbLpTL7nb8XUqKMoVpA74gUgq6ykmWNfgPF+4W5QOEiWsJlWxnrmAU9O112LzYj
	 4upQpGCJjCOiQ==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 00/18] selftests/liveupdate: Add PCI Live Update
 selftests
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527470.320979.9119341305168201435.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7313; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=5My4NVneY2I58LX8AzePIILx5WYE+/djMExMsgU4uZg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt79O+hJamsA5d4SB0ERnCZWsryEq7qQ6FpLL
 OEStPVZf4CJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/QAKCRC7dyhM23N6
 3oEWD/0ZcujJJlxFk1UPlnOVT1ZpTr6FbrfWv0zJoosHiQ/sOv5umVBE3B+redH46MOiSTcjl1L
 ZrAjtoh4C2263L9g+94+xn3LCYvA6SfA419yT9khI4v+IRjqD8KlninUWipquJwoCGQ94eXA7uD
 Ok7BOEkiToJoezncMjryzaC2QMbnc0bUrcdgNk2Uaar2xeE3PJTnGkyEwzmRZgKaAyMmdFiLJvu
 h3MYt+E7BM8Rur0yaWbMsZpzBUnR/c5CRIyn9QjMyjXbtFk0/QXUn3EP08A/VOD2Nuwx6eFxg24
 96gDPrbIQ5S+y6FEk2i5vmJ/8mm4GzgxSrL0T1ExIQRXmA7nldO7WX6GH/rhmIfmj8FBxcu11dP
 ppLNeCxkSVwG9Rd9CQABvHcLQ8vqJqmf+wORSrK/pEKbb5xBMBvNidWBaGSP9fT31psFiRKCONY
 3y2t+oV3cuzf1iWQ9yPiZ/Hrcpw9Fz4Nvr2gn9IqYhqww0Or1D8NNJLKH/6HmMQGBcdsKI1O+Xo
 vf6y+Vhw4PfLcNpHIX9tQo8cvzqYQkPw7r20bSpcqF/+OkFrKS9NsSV1mZZFM1S6Rn/FtfC2F+8
 WsColpa2jU3rslfLMNPr1PCiq7ZPZq5Dg/OY/VVPpviGBJYCRZ9XaJdDC0qMHQeJ6WYEMvxy2fH
 AUo5uK15tJnvHRA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> This series can be found on GitHub:
> 
>   https://github.com/dmatlack/linux/tree/liveupdate/pci/base/selftests/v1
> 
> This series adds selftests for the PCI core support for Live Update,
> which is now in liveupdate.git's next branch [1]. Each test preserves a
> PCI device across a Live Update in a QEMU VM and checks that the PCI
> core keeps the device, and every bridge above it, running: same BDF and
> bus numbers, Bus Master Enable left set, and ARI Forwarding Enable and
> ACS controls adopted from the previous kernel. The tests run on x86_64
> (q35), arm64 (virt) and riscv64 (virt) as part of
> tools/testing/selftests/liveupdate/run-vmtests.sh.
> 
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git/log/?h=next
> 
> Why PCI-specific tests?
> -----------------------
> 
> The PCI core support for Live Update is also exercised by the VFIO
> selftests (vfio_pci_liveupdate_uapi_test and
> vfio_pci_liveupdate_kexec_test). Those tests check that VFIO works
> across a Live Update. These tests check that the PCI core does, and
> both are needed.
> 
> In the short term:
> 
>   - The PCI core support is queued in liveupdate.git ahead of the drivers
>     that use it. These tests let it be tested in-tree, and by anyone
>     reviewing or changing it, without the rest of the VFIO and iommufd
>     Live Update support.
> 
>   - Changes to the PCI core need fast, focused feedback. These tests run
>     on x86_64, arm64 and riscv64 in a few minutes, without any host
>     hardware, IOMMU setup, or VFIO userspace.
> 
> In the long term:
> 
>   - The guarantees for preserved devices belong to the PCI core, not to
>     any one driver: a preserved device and the bridges above it keep
>     their bus numbers, Bus Master Enable, ARI Forwarding Enable and ACS
>     controls. VFIO is only the first user of the PCI Live Update APIs,
>     and the guarantees must hold for every driver that preserves a
>     device. They should be tested at the layer that provides them, with
>     a driver that does nothing but call those APIs.
> 
>   - Driver tests cannot isolate the PCI core. A failure could be in the
>     driver, iommufd, LUO, or the PCI core, and a pass only shows that
>     the driver did not notice a problem. A driver might even hide one,
>     e.g. by reprogramming the device after it is retrieved.
> 
>   - The cases that matter to the PCI core depend on the topology and on
>     the next kernel's configuration, not on the device: endpoints on the
>     root bus or below root ports and switches, bridges shared with
>     non-preserved devices, and command lines that would renumber buses
>     or change ARI and ACS. Driver tests run on whatever hardware is at
>     hand, whereas these tests build each topology and configuration in
>     QEMU.
> 
>   - Checking the end state is not enough. A device that loses Bus
>     Master Enable or gets reset partway through the Live Update can look
>     fine afterwards, but its DMA was interrupted. Tracing every config
>     write in QEMU catches these transient disruptions.
> 
>   - The PCI core support will grow (e.g. preserving BARs and bridge
>     windows for P2PDMA, and preserving VFs), and changes to enumeration,
>     resource assignment, ACS, ARI, or the shutdown path can break Live
>     Update without touching drivers/pci/liveupdate.c. These tests give
>     PCI developers regression tests to run, and to extend with each new
>     guarantee.
> 
> Series Overview
> ---------------
> 
>   1. Cherry-pick "liveupdate: Export symbols needed by modules" from the
>      VFIO series [2] so that the test-only driver can be built as a
>      module (patch 1).
> 
>   2. Fix vmtest.sh to report skipped tests to run-vmtests.sh as skipped
>      rather than passed (patch 2).
> 
>   3. Make the liveupdate selftests Makefile build objects in $(OUTPUT)
>      rather than the source directory, and add a NOLIBC=1 mode that
>      builds the kexec tests and vmtest.sh's init process as static
>      binaries against nolibc. Use it to build vmtest.sh's binaries, so
>      that the Makefile is the only description of how the tests are
>      built (patches 3-5).
> 
>   4. Extend vmtest.sh so that tests can be described by a
>      <test>.vmtest.sh file, which can set the test binary and its
>      arguments, kernel modules to build and load, extra QEMU arguments,
>      separate command lines for each kernel, and a host-side check to run
>      after the test passes in the VM. Make run-vmtests.sh run every test
>      defined in a subdirectory (patches 6-9).
> 
>   5. Add a test-only driver, luo_pci_test_driver.ko, that binds to IGB
>      devices and hands out files that can be preserved in a Live Update
>      session. It lives in tools/testing/selftests/liveupdate/modules/
>      and is built through TEST_GEN_MODS_DIR (patch 10).
> 
>   6. Add the test binary and the first test, which preserves an IGB
>      endpoint below a root port and binds another (the control) to the
>      test driver without preserving it. Add the Kconfig options that the
>      PCI tests need to the Live Update selftests' config files
>      (patch 11).
> 
>   7. Trace PCI config writes in QEMU and check that none of them
>      disrupts a preserved device or a bridge above it between the end of
>      stage 1 and the end of stage 2. As a positive control, the trace
>      must show Bus Master Enable getting cleared on the control endpoint
>      during kexec (patch 12).
> 
>   8. Add tests with an endpoint on the root bus and below a switch, one
>      per patch (patches 13-14).
> 
>   9. Add tests that boot the next kernel with a configuration that would
>      change preserved devices if the PCI core did not adopt their state,
>      one per patch: pci=assign-busses, pci=hpbussize=16, pci=noari in
>      the first kernel only, and different pci=config_acs= in each
>      kernel. The ARI and ACS tests also check that the bridge above the
>      control endpoint does change, i.e. that the command line takes
>      effect (patches 15-18).
> 
> [2] https://lore.kernel.org/kvm/20260714151505.3466855-1-vipinsh@google.com/
> 
> Building
> --------
> 
>   make -C tools/testing/selftests/liveupdate
> 
> builds the PCI test binary and the test driver along with the other
> Live Update tests. Like other selftests modules, the test driver is
> built against the running kernel by default, or against the kernel
> build directory given with KDIR=.
> 
> vmtest.sh builds the test binaries with the same Makefile in NOLIBC=1
> mode, and builds the test driver against the kernel it boots.
> 
> Merge Plan
> ----------
> 
> This series applies on top of liveupdate.git's next branch [1], and
> should be merged through liveupdate.git, matching the agreed-upon tree
> in the MAINTAINERS entry for PCI LIVE UPDATE.
> 
> Patch 1 is also part of the VFIO series [2], with a commit message here
> that doesn't refer to vfio-pci. It can be dropped from whichever series
> is merged second.

Thanks for re-working run-vmtests.sh, everything runs cleanly on my end, 
please address a few nits, and I think we can take this series in.

-- 
Pasha

