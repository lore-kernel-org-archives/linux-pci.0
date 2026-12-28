Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494278;
	b=TVC6qtKuOFIvAEiEiVUt5KVFmB8tXHK7XQdvDNKWCwg1LuJoIbW3ee8kp2bMQRFBEfjF
	 rzd7XF24mNPgY7JZ4BWrQHlmY79dDBB1aDOE6rBtAU6DYJqPGq0jffLxb/1ZD8tjwiOjP
	 dsJeIdZn7NQEUSgfnPXKQ4nThZPbK8s9aUS/pMQ61MQqkzQLWh9D/4Gt+kylyz8BeOcRQ
	 EDDUqDhVFNYIFO71byK3M8idXiXjn/XBJ+C0IdqUYrLb7o6X7NaRWdLhmzA4wgvH/M5SZ
	 Hq3gkO3nTp0t9fLvFQiVdchFW+dT+g721Sss7TGmapXNqMCh7fcB429yEzGPwVJXbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494278;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=KmGg3vkY6MCqYte0bMwTrVTjV0AJ7GXJBXNEx6DWRuM=;
	b=bV6uzP9vAnG+zdq4dST5Xl2N28ezWWPylsu9U1Oq2qlVV8G9k1KlfFMdrM8fV9AsXtiG
	 YslHsGvaPkZaGKdnJvlsuucrOwl37I6vEeTFUfLGKL7RsVMZM/QMoyQt1ME5mJxiEcxir
	 VtyHyt4Vi90KppTk3veUtIvnOxz1U5KTUNo8Sit9YiGHdHAaERF0mvg0hjhB6n+XmoR6J
	 QBuIWcP5fRr7wizoOnJmm2SfILOs7V1mwVUOz4IHrNRkOl65oZ+q+nERnBPmxcZWCFaQs
	 lu7zQAh9YFOdjJNLkRTWS3yWsaEfwtpzrktkkfFZ8hyOjX1iVyrUyXac6fcLo4d4H6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ga5/tAXS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA61606A685;
	Mon, 28 Dec 2026 21:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ga5/tAXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D7C1F000D9;
	Mon, 28 Dec 2026 21:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798494278;
	bh=KmGg3vkY6MCqYte0bMwTrVTjV0AJ7GXJBXNEx6DWRuM=;
	h=From:Subject:Date:To:Cc;
	b=Ga5/tAXSLKUHCVWuXZyGiAsF1sBALG0aj8vB/u0UqP18Dec7E05VsZKF06HwNVhgf
	 uHHC4aO0e7nO43enei8nPa2GRYfJAgLWSX1lPDtD/wvHgW8d8avGvJIyjBqDm1PCiz
	 s4zn6n0xpP09KDOZhKVEM6alTzwk631AokcQCx5wVHfoaUkvn+RI/0npBPq0SGW7Gz
	 3M/vPiL3RUHC0uEcY/mMm18CPfvoLXbAuhb+kwx73wMFnN/MFsnFmV8WLMH6ONXBjd
	 6IJLd2lnJrn1XJ27ifPHSE62fRg7Ni2Pwe6CuRtithh7i+nSSfeaWs2QGFbEmQPF7w
	 Z8cZ+XJN6sBpQ==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH v3 0/3] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled
 Root Ports
Date: Mon, 28 Dec 2026 15:44:32 -0600
Message-Id: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5EQBBA0atIraeS7mIkXEUsNDWURJMuRCLur
 pnlW/x/gnIQViiTEwLvojL7iPSTQDs0vmeULhrIUG6JCJupw01dhmFBP+OkgoW1mTP8TdkUEMM
 l8E+Od1rVf+vmRm7X5wTXdQOuFgtKdgAAAA==
X-Change-ID: 20261222-amd-usb4-rp-no-msi-9114b0e53e09
To: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, 
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 "Mario Limonciello (AMD)" <superm1@kernel.org>, 
 Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>, 
 Marco Sousa <marcomsousa@gmail.com>, Joe Curzone <jcurzone@gmail.com>
X-Mailer: b4 0.16.0

On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
tunneling cannot deliver its own PME as an MSI. The PME for this root
port is internally shadowed while in D3 and doesn't get properly updated.
It returns Unsupported Request for the MSI write while the Root Port is
in D3hot.

On some platforms this triggers DPC, which disables the tunneled link,
so a device hot-plugged in this state never enumerates.  This needs to
be investigated separately.

The firmware also signals the same wake as an ACPI GPE that does
Notify(Device Wake) on the Root Port, and that path works and is used by
other operating systems.

These Root Ports have no INTx pin, so MSI can't be turned off without
breaking pciehp, and disabling native PCIe PME permanently would drop
in-band PM_PME from downstream tunneled devices while the Root Port stays
in D0.

Instead, keep native PCIe PME enabled in D0 and disable PME Interrupt
Enable (and clear PCI_EXP_RTSTA_PME) while the Root Port is suspended in
D3, re-enabling it on resume.  Also clear pme_poll on these Root Ports to
avoid 1s polling in D3hot before the first ACPI wake.

Changes in v3:
- Add prerequisite Patch 1 to refresh saved PCI state in
  pcie_port_device_resume() and pcie_port_device_runtime_resume() after
  port services re-enable their interrupts, avoiding stale PMEIE=0 (and
  similar stale state for pciehp/aer/dpc) in saved_cap_space.
- Address Sashiko and Priyank review feedback:
  - Use synchronize_hardirq() instead of synchronize_irq() to avoid an
    AB-BA deadlock with shared threaded IRQ handlers (e.g. pciehp_ist()).
  - Check data->noirq in pcie_pme_irq() before reading PCI_EXP_RTSTA on
    shared IRQs while suspended.
  - Schedule data->work under data->lock in pcie_pme_irq(), abort runtime
    suspend with -EBUSY if work is busy or a PME is pending, and cancel
    work on system suspend to avoid racing with D3 entry or dropping PMEs.
  - Move system-suspend D3 PMEIE disabling to a new suspend_noirq port
    service callback (gated on !skip_bus_pm and target state >= D3hot) so
    s2idle PME wakeup keeps working when the Root Port stays in D0.
  - Track irq_wake and D3-specific noirq state separately to prevent
    unbalanced disable_irq_wake() and stale state on suspend aborts.
  - Check pci_target_state() before disabling PMEIE and re-enable PMEIE
    via pcie_pme_d3_abort() if the port remains in D0 after runtime or
    system suspend power-state transitions.
  - Service latched downstream PM_PMEs on resume instead of discarding
    PCI_EXP_RTSTA_PME unconditionally.
  - Set suppress_bind_attrs on pcie_pme_driver to prevent sysfs unbind
    racing with parent runtime PM.
  - Only clear pme_poll in the AMD USB4 quirk when ACPI wakeup is
    available on the Root Port or its host bridge.

Changes in v2:
- Drop the patch moving PCI_CLASS_SERIAL_USB_USB4 to pci_ids.h; trust the
  "usb4-host-interface" ACPI property on AMD Root Ports directly.
- Keep PCIE_PORT_SERVICE_PME enabled in D0 so in-band PM_PME from
  downstream tunneled devices still works; disable PMEIE only while
  suspended (runtime suspend and system suspend) instead of permanently.
- Clear PCI_EXP_RTSTA_PME on suspend and resume (including runtime PM) so
  ACPI runtime wakeup is not blocked by stale Root PME Status.
- Clear pme_poll on matched AMD USB4 tunneled Root Ports to avoid 1s
  polling in D3hot before the first ACPI wake.

---
Mario Limonciello (AMD) (3):
      PCI/portdrv: Refresh saved state after resuming port services
      PCI/PME: Allow quirks to disable PME interrupts while suspended
      x86/PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports

 arch/x86/pci/fixup.c       |  32 ++++++++
 drivers/pci/pci-driver.c   |   8 +-
 drivers/pci/pci.c          |   2 +-
 drivers/pci/pci.h          |   1 +
 drivers/pci/pcie/pme.c     | 198 ++++++++++++++++++++++++++++++++++++++++-----
 drivers/pci/pcie/portdrv.c |  27 ++++++-
 drivers/pci/pcie/portdrv.h |   3 +
 include/linux/pci.h        |   1 +
 8 files changed, 250 insertions(+), 22 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261222-amd-usb4-rp-no-msi-9114b0e53e09

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

