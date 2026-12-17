Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466681;
	b=HXY67XfzDFhOYjs1VPKdx2mgX1/0nOzZcj4P4rg+aJ5Jfyzm0RXHuF8ibw0G6wrJSCpR
	 Q8iyrGGjIKbHdNMQ/J9IziZIkKhwAKvwnKVrBOlDOBlOWEwPkbJEkkP1SQhGtlukA13bI
	 xb6evU2vnSNW/QILNyyPckvGjGMYmQVSbhwavn0jPCUozcU7Otc91njzDZ161CI2c9uJG
	 dyYYr6tkPFvAMOt2qm/OCywS8kMHxO9/3MoHHG3Zd+O2Wpl1EjoX572GHnKUsTcai+MZH
	 laryo0qsBD7WDQpOaoyhGV3Y60PXxMrEALv4KqtNsweMOSh4P4PPBntQDB6xtD/L/WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=Efqhq0xrYwejoHAAeSW57bTSIGT2S3VfcCBRu5I1CKg=;
	b=jAFJrwGqyp+gNBYOZo6Cs3hv7oS/KT8AgZ31IIuAZ7tfpjSzJCNkdhWxhsGuO7BiimRo
	 /cIxavoa7/WLqQ9Cmaz4s+eZ5hmdwPbfmGhiWSQ3h0orRWLu+2TBQaO66trzjZtZLHXaK
	 VkI8hCtDajdt23lQaKKq6j1Rt4RgzMihHnQQa/fAvYZjiVUk4cxsi8V5HTP6mhUm2tFCF
	 x6Bj5fR7+deFYndES6UdXV03Tv2NvXLfLd3r2gim7RrxOvTZ7ADWrfSZ9fog7Re7qPk1F
	 t0Pu7saHoQOM6+kYQPk6vJh8tkk4kqks3YGgJE7av/EIKpfVT+j6nHGFYm1qaiwOcMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk9cD9rb;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B9E606A324
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 00:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B9E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk9cD9rb
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so125969a91.1
        for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 16:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466681; x=1798071481; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Efqhq0xrYwejoHAAeSW57bTSIGT2S3VfcCBRu5I1CKg=;
        b=bk9cD9rb8RdM9CigFyHnQR6p8D2zSe5BYlDcjV/CSwZ8/yrzhyteFwZ2b4YyTDDFPx
         +zpVGAVJUJKQl5xJVg7zbiXCkWDPuzM4LWN4HdP+t6Nq0h0ctHehBDX9/kAmzsOv25hp
         xMnETHhdMSxRtaRxim9qv6P9KfqC0iSn7nGq91mE0f5u5fa5E3LFa0pQGFCt7cwMbgXi
         fhqjBT0IaicMNSjBBWy6hvTD8jlMkpVQbd2NKMQm2OqJbfSaK5/Zzyp6gveZZd34+BJY
         js/Zcax/cp9Vy2TTV+a6u3JMBVUf8bhDJcP7xA5QGUEgudagTV9/HbS/8JdOM5kmfy8r
         Q+0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466681; x=1798071481;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Efqhq0xrYwejoHAAeSW57bTSIGT2S3VfcCBRu5I1CKg=;
        b=ThJSZuoSWQ7oUXFNQ4blS45UVCGCoer58LazPSFBy81bkOGFhxQpGbRgrIKLtsYu1n
         uB0PNvmNSXULyq+bJkRDoZa9NtPXXPisVjU0Uwha+t1Yl5sCCAscRIxXtrWAnlu6Yl47
         mvA1F0Rp/NUuwEYEcKSATcI1MzlEseod98rYJhmPT+TaFYC+q1/t1FX2I6HpYspYnk+h
         keJYaMAeV4bJV8sHPi6FhUiI1lYPUcDNBFORzbaqbnQg9ODrzgMFIloRfNQcIAJOBM1C
         qzIhZNC5btThTdi8DCGPkHCFZyohGTDRzdXeOr0aLYpttCjWhCWxXioLFmmKn6VcFate
         7cjw==
X-Gm-Message-State: AB4q+uFpzX6luc5UEM699Oi0QtJOzQ19nO2H1SAXoKT/vEu9lficis3S
	KbkTVX4bfo4IQOW1ZCacg6q+ES/RZ0kgGtHbp2OfqZW5wsTZhg6P+ebLn9i2RXFG30o2D6rhzvy
	ENHoLMy5oBiH3ITWepgJwhkKTxuhBLqKmYQ==
X-Received: from pjvf4.prod.google.com ([2002:a17:90a:da84:b0:3b3:e838:829d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5547:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3b95e36c078mr1030251a91.17.1797466680615;
 Wed, 16 Dec 2026 16:18:00 -0800 (PST)
Date: Thu, 17 Dec 2026 00:18:00 +0000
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
Message-ID: <20261217001759.1638165-2-rathodpriyank@google.com>
Subject: [PATCH v3] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Lukas Wunner <lukas@wunner.de>
Cc: linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
whether the TLP log was captured in Flit mode.  A Root Port may have no
subordinate bus, e.g. when bus number allocation failed during
enumeration, in which case an RP PIO error dereferences a NULL pointer.

- Skip reading and printing the RP PIO TLP log when pdev->subordinate is
  NULL, while still logging the RP PIO ImpSpec Log and clearing
  PCI_EXP_DPC_RP_PIO_STATUS.

Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v3:
- Guard only pcie_read_tlp_log() and pcie_print_tlp_log() with
  if (pdev->subordinate) so PCI_EXP_DPC_RP_PIO_IMPSPEC_LOG is still
  logged when present.
- Link to v2: https://lore.kernel.org/linux-pci/20261216182630.3258667-2-rathodpriyank@google.com/

Changes in v2:
- Skip reading and printing the RP PIO TLP log silently when
  pdev->subordinate is NULL instead of assuming non-Flit mode, per
  Lukas Wunner and Ilpo Jarvinen.
- Link to v1: https://lore.kernel.org/linux-pci/20261216040921.1060098-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..999f8f861134 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -207,12 +207,14 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 
 	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG)
 		goto clear_status;
-	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
-			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
-			  dpc_tlp_log_len(pdev),
-			  pdev->subordinate->flit_mode,
-			  &tlp_log);
-	pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
+	if (pdev->subordinate) {
+		pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
+				  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,
+				  dpc_tlp_log_len(pdev),
+				  pdev->subordinate->flit_mode,
+				  &tlp_log);
+		pcie_print_tlp_log(pdev, &tlp_log, KERN_ERR, dev_fmt(""));
+	}
 
 	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG + 1)
 		goto clear_status;

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
