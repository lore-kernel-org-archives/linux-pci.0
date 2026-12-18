Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565952;
	b=SOAGzHKnN1QGEa5a28YQy9jqkS4DvjvsjHQ6fNubfkJURGYcr8c/JRg8oJlq2VB6mQa/
	 Dgi48gQr+fQuYxlZ/JKa3NIEBFs1q3Oqff3Vg5cwUIrHndh0cbsRFbtRfq8ygjlmQ5Eai
	 Rd3mvcLmjxhtp8iNuMA2rrzosKkuY3bPv/k44gpeQAOh9ezg7/Mix3xpBoKGu6/kT19WZ
	 a2II9Mayix9X4W0hPMgDaHm1+mB/4AA0FfZ1CfKbbIrLgsECu4XnpDwBJF8wA81Fr1iEp
	 G8XAQWkBkZu44PfAiJLPZ2efV3J5Q/LXCIIJmr+2UrZRh/uUZbBG3rd/WD+AQNkDjPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
	b=bUOepMiLEx91bQgsIacNqkwAwtZEE8Q5mYCDOB9UpJLwc5UZ6czJLV9+TTzYQEff4Oj+
	 +gKrXmNYTvMo8YAdc2//2aQjlAd48QN7JP8Z7txBixyr5PZCqW0i58G2bN3kq74QMdqCc
	 5I/eOGjeCAYxnbV7yHZwdR67iT/huVrj3JRhKbDRn9d+eEReBbSBL/rjOX428SCaBESj6
	 MopQ6rDABsRNwF473BQVCUfep0EiugVqtDelOL26eesOsHprXbpfJumg1KmYYL7+TxZYI
	 E1uzOVybu3DAwLabABiscn0DlqJVrSZmWyDvbjppnk3VJU4gvXvKSJb46GkXB61vV5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cp08RNUN;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3995D606A32C
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3995D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cp08RNUN
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b95f6de924so1625553a91.0
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797565952; x=1798170752; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
        b=Cp08RNUNquLPN0xZkHYADuWB6ArhjCqzOZHbmoKj5OVflqfFJIk95eTKqmUoYN8oj9
         QprlvqlSW7no8b5MCgmcAJvkBgsI2v6cCcBL9JXdEAaMewdidtxw6AyqlVeRTA14jRk+
         oqq5Z0x0H+DwrfqZZyutDGVRd2kR+izs7Xt2AWB6Vc1yF+Pf9cheiIr8ohz1jI+u2pDc
         r4nMg37uNyKGaQGzCPOWddCaPUffYEHWKJgTgOtlEdlszYjL36bEcJjJ3lh8gBsn8JIk
         jSb1MJPONgyNYUsz2tGeI+iZMsCcnisjWuurqpLXSm6BR7BU1IKyrcoP+U3khVTwh/kp
         w2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565952; x=1798170752;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
        b=NVcEPktl+XSxtGEYDdU2YNdqqKbPtmw6TISU9K5O0gTlgYzEvMMcfexF5eIHoFQwyv
         wgaI0Yl4Wxgl7E/ylKAjcGPYOGybdpIbJEIVWoIIUCr2BUZs9lIBf1y83Cw4bzDiir8s
         0vDwRx8nyFOCz0PvqfpXl2kTEYj3Ab/JGUfbx7mQUQdRfZsTh+UZBjUyeKiMoHSrUNtE
         ccykRhCcIROMzpcBDPrBBdk8yG8qxo/J6EPPM7496ga1cgIAem6+/YUVZvOsYPdatl12
         KHWjVwqrAh7Hb+4Fe8y/JPIhP8htxZ5pGMdmduXOQTkuUleOSGC8nJc+Wlof8Gpwm8dW
         AH2A==
X-Forwarded-Encrypted: i=1; AL+hErHaGK7oA16HKpEvujXzEdbPXbyMsotLuS1LBa34ny/oAAPTYM7N8u+DsMJ4fZl4fTF76KCJdaoqt5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGffgvbAnfwcKz9kf1u0sWce3KBByU3ln8IMziurv/uetD2sDKW
	BYIIp9XjLxZ7ZSMeU+kPughLgP+OIVKscZSGDXqptxgm/7k4HfL+t7k7SRw2+S9cns1eWKgxYHe
	DfhIGLc0oQDDa5kQjc/4iW6JCGjsz4HrZ7g==
X-Received: from pjpb10.prod.google.com ([2002:a17:90a:990a:b0:3b9:6a55:1b1b])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr767615a91.17.1797565951261;
 Thu, 17 Dec 2026 19:52:31 -0800 (PST)
Date: Fri, 18 Dec 2026 03:52:28 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218035230.3496134-1-rathodpriyank@google.com>
Subject: [PATCH 0/2] PCI/AER: Expose AER configuration registers through sysfs
 and add KUnit tests
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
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

Testing:
- KUnit (pci_aer_sysfs, x86_64, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y): 5/5 passed, 0 failed, 0 skipped, 0
  lockdep/WARN splats.
- Live QEMU q35 (x86_64, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
  CONFIG_HOTPLUG_PCI_PCIE=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y) with four AER/ECRC-capable
  pcie-root-ports, igb (PF + SR-IOV VF), e1000e, and non-AER devices:
  verified 615/615 checks across native AER, pci=noaer, and
  pcie_ports=compat boots (attribute visibility/modes, read/write/restore
  parity against raw config space and setpci, saved-state persistence
  across igb FLR reset, RsvdP/malformed/overflow rejection, CAP_SYS_ADMIN
  and DAC enforcement, and e1000e hot-remove with held fds returning
  -ENODEV + rescan) with 0 WARN/BUG/lockdep splats.

Priyank Rathod (2):
  PCI/AER: Expose AER configuration registers through sysfs
  PCI/AER: Add KUnit tests for AER configuration sysfs

 .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
 drivers/pci/pci.c                             |   12 +-
 drivers/pci/pci.h                             |   33 +-
 drivers/pci/pcie/Kconfig                      |   12 +
 drivers/pci/pcie/Makefile                     |    1 +
 drivers/pci/pcie/aer.c                        | 1652 ++++++++++++++-
 drivers/pci/pcie/aer_sysfs_test.c             | 1841 +++++++++++++++++
 drivers/pci/pcie/err.c                        |   67 +-
 drivers/pci/pcie/portdrv.h                    |   18 +
 drivers/pci/quirks.c                          |    5 +-
 10 files changed, 3626 insertions(+), 110 deletions(-)
 create mode 100644 drivers/pci/pcie/aer_sysfs_test.c


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
