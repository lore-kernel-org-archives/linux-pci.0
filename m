Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626922;
	b=11cK+EcHpVnjvRc3Dh5uQBGsdgJPASyJLUIfrCAKerEd2CJNtrFM1oKJOPskL0fUn3UQ
	 kwccbZ1AxioLAo0IfDdIt+wA1CvkeWK2QovUnnA7cg9YeDjZGr0j1ZYUBqKVOS4N1S4x2
	 N2FvvOOUZmv0c/ocPvibUqNdLq8P8KSZUyLwyms+1/87BfU22gzYmxtITn07aFAlC0bGF
	 tyS6TlyiynF2uPsmSroam8E4vOVIIYVNzBltNzuJx8oOXc1rVyQ+frlzh3fxYNg1M8S2t
	 1aYwNiYA/Z3f0ykAHCR5mnABdsJle00MWO0U6MmT1JY8Ap2noMJUMD2HiKMWHrUUaNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W7xyZaNILBaK9qpHIKyK/XSqPwfwTKmQ5dDYFiwJJ04=;
	b=UPAkCC8aQ2CAk9vKbkEUXi1xPmAjY6Jfnn8xpnSLdXMwWkIIyF4Gd1cUenV7cPrHWq1i
	 wqnBlenl8eiXBV0rFj1NieblT37+FL8XhegOAVqp/Ff+2p72APhq8HHN12PWf8mixrK4L
	 NQ41Hpp9bfy0G0/q15UknlVxksULR5/5t/yG6yhVH7rd4RQ4L5up+5MQxqnXrOv0KpTtP
	 egb72wh9r76kkji4ROhgu0q06t1oGUrJ9MJ/rHA3cdKO9yCia2Zk05xphA9hcN0D0n71h
	 gD2cmFQ2nglfHt87Ozs56kzYMq0JKJqEu/7MoAxs5C/X6ls7PECJxkycEHtlB8+PiTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prXJjofb;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45128606A32E
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 20:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45128606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prXJjofb
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08491d837so16062745ad.0
        for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797626922; x=1798231722; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7xyZaNILBaK9qpHIKyK/XSqPwfwTKmQ5dDYFiwJJ04=;
        b=prXJjofbFI854eEz6uVzBsf3oEYcBbScGphyEf5KrNRcjC8z6/3N1BUd0tMWfViO0z
         xWmj/217YFV4j6rYkHb/KLbgT8yOXv6c3n+UiQSs7IU3PwjEfCRqVYxLxF3/9uhf5TR8
         R1moFc/uShM0r+VNUUVaTiACzc/nddTeOkp6CT03TpV6iqyzZGGYWspvFFf5dFDJeizX
         nvKmk0RJQF0stzVSEVWaMzoMAgutmSG40ydYBUXb2FRZD7rQC3u1H6LMquBi9K4R4HmT
         BboETdTPsui/R25+wEQrnDaGIoBKD0UhQDX1VLzXkaSjzLgyn1os5S3LfeJIQaSsjSgw
         U+Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797626922; x=1798231722;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7xyZaNILBaK9qpHIKyK/XSqPwfwTKmQ5dDYFiwJJ04=;
        b=zANGCNAUTneFI9q0io9DChNa2SWEfLrzU8KzS6ZZg+MDZD6XFjrSHzkmf9JD/xf6CO
         NMxmuwPZ5bX/59uSXQxoNfza5+ToMANX27ylyhwvt11kKG0fn72lcL5BFFVdYyJJPXWC
         7AJRf0n7LpiElknRRXX2ez0BYIJU6GuxgmcBGDJGeZ49Jatu8qV2e2EGyaw1lea4ZSYL
         ftVLhJbtOL75kdYVJlz4+ZbT3AO0ANzvxOCibHst2JXR3tHNSq63weMs/z8Pj8kdMmCa
         xEaYACa5K1Kp/FwIBUcRte/Hi5NI1sTmjN1B9vk+hMl8lK0EJ5B6eckmn1uZAsgNvQ9Z
         NUmQ==
X-Forwarded-Encrypted: i=1; AL+hErHnb/dyvH9yJiw1/HtVkgs0VIxcpo+NrI2QvKy5Qelj4/g7RV2sFrwV4zMW1hJbJ7cnFChvhQjkccI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEThOxiRpHfxsFGBSUkD62diopY/bImp9/36iBDfzT75bvH/Uvm
	UwMLn9B++TbiU2FA0By9V2SfGfUPG/8nWoFqAHnSUVAU6ZaJbYEkRJS/pyTM3FV3ZzW7tjIFJpV
	egfFBSpo/jPahvmx/hPPmt0Ke/vN4soB42Q==
X-Received: from plkb8.prod.google.com ([2002:a17:903:fa8:b0:2f5:1b1:9b20])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:c412:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f56b538429mr29772995ad.11.1797626921476;
 Fri, 18 Dec 2026 12:48:41 -0800 (PST)
Date: Fri, 18 Dec 2026 20:48:38 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218204840.2828292-1-rathodpriyank@google.com>
Subject: [PATCH v2 0/2] PCI/AER: Expose AER configuration registers through
 sysfs and add KUnit tests
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Expose per-device PCIe AER configuration registers under
/sys/bus/pci/devices/<dev>/aer/ (uncorrectable_mask,
uncorrectable_severity, correctable_mask, ecrc_gen_enable,
ecrc_check_enable, and root_error_command) along with a KUnit suite.

Modifying AER masks, severity, ECRC enables, or Root Error Command
directly from userspace via setpci races with aer_irq(),
pci_restore_aer_state(), and quirks such as pci_aer_mask_cor_error(),
loses settings across FLR or link resets because saved AER state is not
updated, bypasses kernel lockdown and RsvdP validation, and cannot safely
handle stale Root Error Status latches when enabling Root Error Command
classes.

- Patch 1 adds the CAP_SYS_ADMIN sysfs interface (0600 when native AER is
  active, 0400 read-only on VFs, pci=noaer, or non-native hosts) with
  Documentation/ABI/testing/sysfs-bus-pci-devices-aer, RsvdP and Table
  7-149 bit 0 enforcement, lockdown checks, PM-runtime safe reads/writes,
  saved-state persistence across resets, and class-filtered aer_irq() /
  Root Error Status handling.
- Patch 2 adds the pci_aer_sysfs KUnit suite covering visibility, masks,
  severity, ECRC, root_error_command lifecycle, aer_irq() filtering,
  negative paths, and PM-runtime enforcement.

Changes in v2:
- Patch 1: Add aer_pm_runtime_get_active() shared by
  aer_config_rmw_dword() and pci_aer_mask_cor_error().  Keep
  pm_runtime_resume_and_get() as the fast path; when it returns -EACCES
  with runtime PM disabled (such as the enumeration window between
  pci_device_add() publishing sysfs / emitting KOBJ_ADD and
  pci_bus_add_device() calling pm_runtime_enable(), where pci_pm_init()
  already powered the device to D0 and marked it RPM_ACTIVE with
  last_status == RPM_INVALID), retry with
  pm_runtime_get_active(..., RPM_TRANSPARENT), call pm_runtime_barrier()
  and pm_runtime_resume() to settle in-flight or concurrent enable
  transitions, and reject devices that remain RPM_SUSPENDED (or
  PCI_D3cold under pci_cfg_access_lock()) with -EACCES.
- Patch 2: Extend KUnit runtime-PM tests to cover pre-enable RPM_ACTIVE
  in D0 succeeding for both sysfs writes and pci_aer_mask_cor_error()
  with balanced usage_count, while pre-enable RPM_SUSPENDED, disabled
  RPM_SUSPENDED (D0/D3hot/D3cold), and disabled RPM_ACTIVE in PCI_D3cold
  all reject writes with -EACCES and zero config writes.

Testing:
- KUnit (pci_aer_sysfs, x86_64, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y): 5/5 passed, 0 failed, 0 skipped, 0
  lockdep/WARN splats.
- Live QEMU q35 (x86_64, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
  CONFIG_HOTPLUG_PCI_PCIE=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y):
  - Verified the real pre-pm_runtime_enable() enumeration window
    (pci_scan_single_device() / pci_device_add() before
    pci_bus_add_device(), disable_depth=1, RPM_ACTIVE,
    last_status=RPM_INVALID, D0): v1 failed sysfs uncorrectable_mask
    writes with -EACCES; v2 succeeds with balanced usage_count.
  - Verified disabled runtime PM with RPM_SUSPENDED (D0 and D3hot) and
    RPM_ACTIVE in PCI_D3cold all reject writes with -EACCES, while
    runtime-autosuspended reads stay suspended and writes wake cleanly
    (0 WARN/BUG/lockdep splats).
  - Baseline v1 matrix (615/615 checks across native AER, pci=noaer, and
    pcie_ports=compat boots, FLR saved-state persistence, RsvdP/DAC/
    CAP_SYS_ADMIN enforcement, and hot-remove with held fds).

Priyank Rathod (2):
  PCI/AER: Expose AER configuration registers through sysfs
  PCI/AER: Add KUnit tests for AER configuration sysfs

 .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
 drivers/pci/pci.c                             |   12 +-
 drivers/pci/pci.h                             |   33 +-
 drivers/pci/pcie/Kconfig                      |   12 +
 drivers/pci/pcie/Makefile                     |    1 +
 drivers/pci/pcie/aer.c                        | 1698 ++++++++++++++-
 drivers/pci/pcie/aer_sysfs_test.c             | 1899 +++++++++++++++++
 drivers/pci/pcie/err.c                        |   67 +-
 drivers/pci/pcie/portdrv.h                    |   18 +
 drivers/pci/quirks.c                          |    5 +-
 10 files changed, 3730 insertions(+), 110 deletions(-)
 create mode 100644 drivers/pci/pcie/aer_sysfs_test.c


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
