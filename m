Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564994;
	b=gQiu8fxIjG1HABAShfkE+prmCPdcXNYpe9TwnfVreCYksn6GQ2tSNqDJ+kdpJpeg/6hc
	 +Ip6ixu5MQaQahHlm38nS7XwA/bnB+s26vCpnCBnjVkSW1UQoFsLOCxZEXI3XqXKlqqBx
	 14sjT3gEuWZCtEXRW5pDl9kzOICZM9ldJQNs31FvEpC1yPW0rTzPsuwWfcMHv11ut6TDq
	 JMjHHl5UeksgfbDg5pIacY+Dys4jk1Ek3ER2CBvDHyD2AszJ12ItTmQ3+ywmHYYrUk1Go
	 kHsqutwlXV+pGwQnvV8TiQGr4rVcw44TQbPIzNPqtl2ch949s/SG/nvnTm7v+pySX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
	b=swKKLpXEdfoVf8aLP86YN2Tyh9fevvoWBDpTv/j09e6li6q+m3pNRYb55xQt7L8ljUae
	 9h67Q2TKYy0GJupiV2zYH5yyX7XbwL2Fr5vHNbG9M+AjmPRtAxH9qmClFbptWMxNGGFr/
	 WJYCBdTqahj/ziY23yNjERyX2onmDTFDKsz4SmkHiNjdeK+DCFKzqWB1Tkm+2t7F5vbLq
	 brmLOc8OQRyTFXjyMgnDn/jixCBVIvrt2Yv0paSB4lYDxA/+W8Tp/v+eQZ5Wer/0YBw4s
	 +euh+uzpcKlFXB4nKXCZxBt8Hm4vR+tnU+iuRu9EkOxPY05WQKB3VoX4YBtHz4VLhkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kAaV74lZ;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42716606A6AA
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 03:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42716606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kAaV74lZ
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2055131a91.2
        for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564994; x=1798169794; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
        b=kAaV74lZP69myTJrraGXMvza59IvujHjbz1o8SLZePqdpBX0XFkzvb29W7pzPX1ofg
         sIGgVTYdUlY8+LkK7NN8rfzYC865cXZGMWbsVpQO5pWPySgC/gaG/0u6a5/m3R2YDkB3
         T0HqfMZyqqRQu/paF2vRmNQvVXD55k/rVgZw8wlaD0NkRD/y4PxR0we4k55C3UpbwsR6
         Wjw6xczuvTOlIpgoFNbqCPTFgzCQt4mZl+igwn8+G9n4KvmmzUp9cQVVkdIdlsXwQu22
         IZvyBxVabz95bswmeDJCHr7LeoeKkX0sdoPr/8DgYcYzReEiLkDgiZA/mW3Gh30xXEv/
         OrJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564994; x=1798169794;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
        b=RSPATrW00ivEbEvURINoo7RdqmgKQSTP2XOCLS1RKt29zinBuz4uNIkf7R7aw7aeQ0
         NBIhMctYvCNXP5woVOps1f+XYfWi7DyNksN5KNbF78nOX6XiOg301D7u2lomhH41ZmWN
         tHy+ffqn4ZVgqSKnC2WCVV1WPrtwouyQuOEMfXlIYRbqXI79tVYTPUvlQuTTPKnaW2on
         /nk3s6CMhxCwVZLicMoaT+0pnHJQPMdZSrdDLmmC5T93VYQD+MtBSNi+9nhL2GIm30Kq
         k8jYOVNREafXLFovC83h0r+j6HVu9Eu9QoFOv+5p3M2AaPjh6GWvhFLn2SsLxwQYg3Ps
         Mj9w==
X-Forwarded-Encrypted: i=1; AL+hErHEyTu1WY1Lml/UVwHVxPIPk916VEwse4V1z10eEXiuyG7ry7iqrpx4g7lHeHWEtm7/ZEXXX5bUAS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF59uWrxiOs8W2bym6bem4QxPDidQZtpaV6Rk1khqY0DI8/C6s9
	arDLrTEBaA89Fk2PVvXbtHCRxZJF6onz7x8b55S8er9shGfIPA8xm4epco+srAwkxvwteS7Mqia
	O+YTe5C1VW/aEaH6BWs2ZSFnaagJoCBruOg==
X-Received: from pjbmg6.prod.google.com ([2002:a17:90b:3706:b0:3b9:70f1:b1e1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b96f55add6mr3192303a91.2.1797564993235;
 Thu, 17 Dec 2026 19:36:33 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:28 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-4-rathodpriyank@google.com>
Subject: [PATCH 3/4] PCI/AER: Tell unsupported from failed resets in aer_root_reset()
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aer_root_reset() returns PCI_ERS_RESULT_DISCONNECT whenever the reset
returns an error, both when no reset was attempted and when a reset was
performed but failed.  Error recovery needs to tell the two apart in
order to decide whether the affected devices are still accessible.

- For an RCEC or RCiEP, probe for FLR support first.  If it is not
  supported, return PCI_ERS_RESULT_NONE.  Otherwise issue
  pcie_reset_flr(dev, PCI_RESET_DO_RESET): pcie_flr() returns -ENOTTY
  if the device's config space is inaccessible or if pci_dev_wait()
  fails after issuing FLR, in which case log FLR failure and return
  PCI_ERS_RESULT_DISCONNECT.  Any other non-zero error comes from
  pci_dev_reset_iommu_prepare() before FLR is issued, leaving the device
  accessible, so log that prepare failed and return PCI_ERS_RESULT_NONE.
- For a Port, return PCI_ERS_RESULT_NONE if pci_bus_error_reset() found
  no slot or bus reset method (-ENOTTY) and PCI_ERS_RESULT_DISCONNECT for
  any other error.

pcie_do_recovery() treats every result other than
PCI_ERS_RESULT_RECOVERED as a failed reset, so this does not change
behavior on its own.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aer.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..da557adf5890 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -1912,6 +1912,7 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 	struct pci_dev *root;
 	int aer;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	bool reset_failed = false;
 	u32 reg32;
 	int rc;
 
@@ -1936,13 +1937,29 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_disable_irq(root);
 
 	if (type == PCI_EXP_TYPE_RC_EC || type == PCI_EXP_TYPE_RC_END) {
-		rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
-		if (!rc)
-			pci_info(dev, "has been reset\n");
-		else
+		rc = pcie_reset_flr(dev, PCI_RESET_PROBE);
+		if (rc) {
 			pci_info(dev, "not reset (no FLR support: %d)\n", rc);
+		} else {
+			rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
+			/*
+			 * pcie_flr() returns -ENOTTY if config space is
+			 * inaccessible or pci_dev_wait() fails after FLR is
+			 * issued; any other error comes from
+			 * pci_dev_reset_iommu_prepare() before FLR is issued.
+			 */
+			reset_failed = rc == -ENOTTY;
+			if (reset_failed)
+				pci_info(dev, "FLR failed (%d)\n", rc);
+			else if (rc)
+				pci_info(dev, "not reset (FLR prepare failed: %d)\n",
+					 rc);
+			else
+				pci_info(dev, "has been reset\n");
+		}
 	} else {
 		rc = pci_bus_error_reset(dev);
+		reset_failed = rc && rc != -ENOTTY;
 		pci_info(dev, "%s Port link has been reset (%d)\n",
 			pci_is_root_bus(dev->bus) ? "Root" : "Downstream", rc);
 	}
@@ -1955,7 +1972,14 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_enable_irq(root);
 	}
 
-	return rc ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_RECOVERED;
+	if (!rc)
+		return PCI_ERS_RESULT_RECOVERED;
+
+	/*
+	 * Only report devices as disconnected if they are inaccessible or a
+	 * reset was performed and failed, not if no reset was attempted.
+	 */
+	return reset_failed ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_NONE;
 }
 
 static struct pcie_port_service_driver aerdriver = {
