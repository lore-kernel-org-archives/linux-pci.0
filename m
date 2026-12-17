Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527070;
	b=M4uk2lK7/ATA3IDQF3/G73JqNYmAhNjvW62OqFbqFMCGvnsS1lL7UPvI9euruIRpU3fr
	 cc0Dy0VqDl9BrP9iZANZlnzMRm9SN7igy+58liJ3/Nq4HvIkxv8dbQW0s1eUzL2uLxghS
	 pxrvHf8c5dcB525UOwa2BPiFEzkGNulmDtWOE+DKDFia1FKg1MixktI2uAoJUq/3zGqce
	 VUmaKSrjQWvAPMn5Mkws6qXbNL6QsgJQl1K2xF5/Fk/A18lEMeMk7omZOOqobQs9LHC3W
	 f/SrBtgODhTnLHzJ6z43z5TArB+DzXLlzRhx+ZRBS2wGXDEiK0TKD/BqmcHExFlB+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9RHwxCjuALD48+tF2vqID2zFWNydq1hpPiQcGO8FmW0=;
	b=XnPBhe6AMy6sqxgEuGh4zQbtB53/iekCb4A4QuIsiCFV3N8spFz6DTwkrzzGsQhf11eT
	 yUlc840xcRRhjmdb0Oltx7LUHKtbGFyByABffUXEjKsiM8T2uctkerNLm1f62+b01R/ti
	 i7dBEogyZe9aca2w9mbvfX85ihWImXYj4OyAOM8wCoGQr0fL0P9oOhGzLk4OlaQ6LkVbQ
	 RznUQfNrnZ526hA6eK60hJi9KdFNnF48BxG2BbllXPPq1GOm0HbL71jdkTzRShsjLVUKH
	 V22wZf9P020htLSI5FWFdC7z0LWAMGeOv2JmrLKMsrCQW5qmmI/6wxINBzx5m96hDJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQ4kjtcB;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92739606A32E
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 17:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92739606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQ4kjtcB
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso10795975ad.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 09:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527069; x=1798131869; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RHwxCjuALD48+tF2vqID2zFWNydq1hpPiQcGO8FmW0=;
        b=dQ4kjtcBBF2F9Vvov9D9Wnuxsq9Ofn3hCIv8AqqzKq6qw2qmnbTRcI0HykbmT8Ds/y
         xqkR3VgdhR8omDoKeSY7+6FaewtjpVM/utB7FylXDY+eWo1U4fHkXa7r/8Cn1CeH8Uaj
         6L5+MlFLFzNgE49nxhgUy1oPZeIEU5Kx9tRrlgx0raH89+kijehhcfGNMEV6RQJhC2QU
         nrmShDekppFnp/kT/C2v9pnJFUv3ecngARg4lNxtAQS/NqmjU5RwlkZSOLcEXbvtNyaB
         Np/UFBQyczP8ggNdkSVkRVX+fGoU+zvk2cOZ8MR1gBH7hmQr/aDmp0vYQWileu1/Ji6Z
         Jzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527069; x=1798131869;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RHwxCjuALD48+tF2vqID2zFWNydq1hpPiQcGO8FmW0=;
        b=TninB6mAkyQ5t9sWSM/VGxqSpqm0sL/Ha4l/b2N9zOTYtkwJAaSHZiJPwNNfd/1Vu9
         jWCJTDMIMJtj0IFgrzTEE/eUyYJELT3SWuUcJ6dalReuqYGAJEMiIMtH1+Ps81i8xrW4
         73LnIy/hMni7k4GtuSYjFijpHmMVDn71QL+JNHNcXHo+VGZeTGhh8M9EcYCY10G0mb7U
         wN5t5nIwLDsx5BR3nkVDXzH3y+ZAhcliXY0kUXgMv3sVlWyIHd+/K+3U1fgAZgAzMAoh
         MEwKiNArgGXwp5O7GzDBkxJbjd2S9SUDg8baH3rHwjvs4xqi5Ga2kC/OFREZKmvPGn2U
         vHdg==
X-Forwarded-Encrypted: i=1; AL+hErFqxoA5p8ZydXRwkzNluACTF0e1zHdxN/bltGDLMZDObunTEQwryDcRYTKspI96k2Ir0cINov8+1eY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU9dInlMhlobqyKDiMVEuX5dBX6gXkLZm9PrBZwqqXHBQYRn8K
	l+cgD/R5bcTsonx1RMiussVSnS2oJpkZhMr9/ZYuD8PkbNReGtn/4o9yol4mvX4AzJeTee4u5io
	YLoxLCyxSOKLpILvRzNk+gS0CaBxm3Jsb4A==
X-Received: from plpn10.prod.google.com ([2002:a17:902:968a:b0:2f0:4463:7c88])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f548a2ed5fmr26155245ad.24.1797527068731;
 Thu, 17 Dec 2026 09:04:28 -0800 (PST)
Date: Thu, 17 Dec 2026 17:04:28 +0000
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
Message-ID: <20261217170427.754875-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/IOV: Add error handlers to pci-pf-stub
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci-pf-stub binds to PFs that only need to enable VFs, but it has no
pci_error_handlers.  On an uncorrectable error below the PF's port,
report_error_detected() votes PCI_ERS_RESULT_NO_AER_DRIVER for the PF,
so pcie_do_recovery() fails recovery for every device below that port,
including VFs whose drivers do support error recovery.

- Call pci_save_state() in pci_pf_stub_probe() so pci_restore_state() in
  .slot_reset() restores a clean baseline captured when pci-pf-stub
  claims the PF rather than stale config space (such as
  PCI_COMMAND_MASTER) left behind by a previously bound driver.
- Return PCI_ERS_RESULT_CAN_RECOVER for non-fatal errors, since the PF
  has no MMIO activity of its own, NEED_RESET for frozen, and DISCONNECT
  for permanent failure.
- In .slot_reset(), restore config space and SR-IOV state with
  pci_restore_state().  The PF precedes its VFs on the bus, so VF Enable
  is restored before the VF drivers' .slot_reset() runs.
- Provide a no-op .resume() callback so PowerPC EEH eeh_report_resume()
  does not return early and skip the PCI_ERS_RESULT_RECOVERED uevent and
  eeh_ops->notify_resume() (which unfreezes SR-IOV VFs on pSeries).

VFs on a virtual bus (VF bus number different from the PF's) are not
visited by pcie_do_recovery() today, because pci_walk_bus() only
descends through bridges.  Recovering those VFs depends on a separate
err.c change; this patch only makes the PF itself recoverable.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I originally hit and reproduced this on real hardware with a
multi-function SR-IOV endpoint behind a DPC-capable port where one PF
was bound to pci-pf-stub alongside other functions and VFs whose
drivers implement error handlers.  Without this patch,
report_error_detected() votes PCI_ERS_RESULT_NO_AER_DRIVER for the
stub PF and aborts DPC recovery for every device below the port.  With
this patch, DPC recovery succeeds and restores the PF and its VFs
cleanly.

I also verified this exact patch on QEMU q35 (x86_64) with an Intel
82576 igb PF behind a pcie-root-port unbound from igb (Command=0x0507
-> 0x0103), bound to pci-pf-stub via driver_override, and two igbvf
VFs enabled and brought up.  Before this patch, both non-fatal
(CmpltTO) and fatal (MalfTLP) AER injections fail with "can't recover
(no error_detected callback)" and "AER: device recovery failed",
leaving PF Command/SR-IOV Control cleared to 0x0000 and VFs
inaccessible (0xffff) after fatal reset.  With this patch, both
recover cleanly ("AER: device recovery successful") with PF
Command=0x0103 (no stale Bus Master Enable from igb), SR-IOV
Control=0x0019 (VFE and VF MSE restored), both VFs re-enabled and
toggled cleanly, and zero kernel warnings.

 drivers/pci/pci-pf-stub.c | 41 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/pci/pci-pf-stub.c b/drivers/pci/pci-pf-stub.c
index da4db4928907..a60ae8169178 100644
--- a/drivers/pci/pci-pf-stub.c
+++ b/drivers/pci/pci-pf-stub.c
@@ -27,15 +27,56 @@ MODULE_DEVICE_TABLE(pci, pci_pf_stub_whitelist);
 static int pci_pf_stub_probe(struct pci_dev *dev,
 			     const struct pci_device_id *id)
 {
+	int ret;
+
+	ret = pci_save_state(dev);
+	if (ret)
+		return ret;
+
 	pci_info(dev, "claimed by pci-pf-stub\n");
 	return 0;
 }
 
+static pci_ers_result_t pci_pf_stub_error_detected(struct pci_dev *dev,
+						   pci_channel_state_t state)
+{
+	switch (state) {
+	case pci_channel_io_normal:
+		return PCI_ERS_RESULT_CAN_RECOVER;
+	case pci_channel_io_frozen:
+		return PCI_ERS_RESULT_NEED_RESET;
+	default:
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+}
+
+static pci_ers_result_t pci_pf_stub_slot_reset(struct pci_dev *dev)
+{
+	if (!pci_device_is_present(dev))
+		return PCI_ERS_RESULT_DISCONNECT;
+
+	/* Restores config space and SR-IOV state, including VF Enable */
+	pci_restore_state(dev);
+
+	return PCI_ERS_RESULT_RECOVERED;
+}
+
+static void pci_pf_stub_resume(struct pci_dev *dev)
+{
+}
+
+static const struct pci_error_handlers pci_pf_stub_err_handler = {
+	.error_detected	= pci_pf_stub_error_detected,
+	.slot_reset	= pci_pf_stub_slot_reset,
+	.resume		= pci_pf_stub_resume,
+};
+
 static struct pci_driver pf_stub_driver = {
 	.name			= "pci-pf-stub",
 	.id_table		= pci_pf_stub_whitelist,
 	.probe			= pci_pf_stub_probe,
 	.sriov_configure	= pci_sriov_configure_simple,
+	.err_handler		= &pci_pf_stub_err_handler,
 };
 module_pci_driver(pf_stub_driver);
 

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
