Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699605;
	b=LDetxxPYRz/L2/hJ7a+8hisZ6xcBMqYk8VOwSy394Ao9yOg+5T2ryK2Pjw2zKAsebeGO
	 X2bzc2dnE5QL4k8GKlNJr6ajIqkeKIFj3tkLnAjL2tcijqEfSXLenap1kA1TAeAro8m/0
	 ZUgD1GT/2/CPYDnHh6PxYGTo1wL+/jMhFCE1FBpF0Ms4IQU32Zn+F4e3RHQrYqZzhtpPZ
	 CqJ27y0gL3BLS0S87FFkiUZTHLtED/lO1J/A/KefqWA+mhdudbPSqx/oBfDqWhMfTeMeL
	 MmdoPFueXCFnV69cynTwjhAj2gOj3I10Gi1/SRjdAu9TEZRzOC3qncEBk8iGl4H77tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=e2nZpql8EiVnE/bwTcxmew2V80REY6iQ7IPzu+PvjAs=;
	b=5luhxmMD9uLQZHxhjhFeA2pHjpc0a2zg3S4xnRzB8kGRcVwnAZmtAO2orPC+YnQ61kgU
	 8BihEwZW7y0TCL4efDfdYkaGcv3q7l3QkoORF9hIVBFj+9Em8pryilmbwNXfZ2qGWUUY1
	 Zrhac5J0bAI84n/w1iKgPLjzn29Gk+kY+QQGGyubDJ00xuL57UMsEjUX7eBWeCcVUkWMV
	 X/38ievpfzK3u5+pNn1IrynXYjW2YDyRbNZI6xG2ekQtBV2y6ZcH2ik59gM7jSl3NRwIl
	 KA7koPrG/rA0uVPGhnV0W9GVos/sPE530Syn0c4b9G+82rhNtVOJNKjhP2E72jxYkrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCOoOXX5;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA31606A6BD
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 06:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA31606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCOoOXX5
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f775b08b46so57477505ad.1
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 22:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798699604; x=1799304404; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e2nZpql8EiVnE/bwTcxmew2V80REY6iQ7IPzu+PvjAs=;
        b=eCOoOXX5sDaziqzHmDrgAE/PVv9sNcjyhv0gaCZ/GC/KSzNK0n0Q9MkHifajbmyr3b
         qBBT4Lnde6kHIcNaSWCTpAOPIzY0WceWKUcitWzqjfjvEt/+vENJZ3hcnwAXJI8fxUEj
         4q3DvOwYKCXmW32Zcx8mBFVsBHl8tinVaDafhKCvR0xQ5qQZsrK5j8jKaMh3j+8AUByR
         BermdkPsXUfSw+Kq7j33YuycCRmMWfJUaSCwxIEqYj3Hv/3HpfHbR2MpSM+Z4uf+PmTg
         uxC7HIXPCL9Qa6e/4dtiLBoa4Q0tU98lhoBxHUNW8+ruJrk9ZwFefgtzjr8yalOUfDVD
         VRbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798699604; x=1799304404;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e2nZpql8EiVnE/bwTcxmew2V80REY6iQ7IPzu+PvjAs=;
        b=aqMPD2508IVYIYXDpvU4RSpsganZZoAo6woYXIQf6LhhOz8efXiPn0hD1ElbzJAB20
         XWPzoLF+6iJLkQyIsaE8wD18A1hydvtOslNcRgjcPEyOvFinSCmhZUBNUxp97lGEVJP5
         Xu3b8N0ZzlKrLksoKSPOJvRCEZJG/LVxijZI5KmVkvAlfvJsPsZdk9nQXYezKjKzeLra
         YlTlSnkQPan5aRs8K6+cXiY5kFyX+XTUvHtCsFWZgaJBxUXyYJIrcn0Aya1DsxYiWThT
         3bgAFZTIAPsqPshizAjBiJawjSuGBx/wBDdCn1Qhzz/jsqyXaa9aBS5Yxec1xEQbcWuy
         Ysrw==
X-Forwarded-Encrypted: i=1; AL+hErH1wqn193c7AVKw7+jkb+VKR5qH5gYxMLd0zNZSnEZMsJzdOYWWNDQkZMOfqBDu5r/Qgj+l2/cJhOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdmzj+0wcbXq1WbpmiZO/sedQ0rP0Cj0CXHu0XHewMe1zUaZoJ
	+jpapI5hN6ryYtxEt53Nho1fwmYoPV8s1dPiH1/dcaJ5s3P0CZ9fQz9SwboO/giZ+FpUyWyX6b+
	eH6o103NB9hQC8JMNf4CTTr5MnN4RFRljHw==
X-Received: from pjvd17.prod.google.com ([2002:a17:90a:d991:b0:3bb:7b71:dea])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a8a:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3bbbbbcde54mr23542171a91.63.1798699604122;
 Wed, 30 Dec 2026 22:46:44 -0800 (PST)
Date: Thu, 31 Dec 2026 06:46:43 +0000
In-Reply-To: <20261230061927.1659072-3-rosenp@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261230061927.1659072-1-rosenp@gmail.com> <20261230061927.1659072-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231064643.3723492-1-rathodpriyank@google.com>
Subject: Re: [PATCH 2/3] PCI/ASPM: Don't save L1SS state read from a device in D3cold
From: Priyank Rathod <rathodpriyank@google.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Vidya Sagar <vidyas@nvidia.com>, 
	"David E. Box" <david.e.box@linux.intel.com>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, tianyaxiong@kylinos.cn, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Rosen,

Makes sense to drop the D3cold-unsafe readback and the redundant
pci_save_aspm_l1ss_state(parent) call.

One pre-existing quirk in pcie_config_aspm_link() worth keeping in mind
when testing L1SS + D3cold: the !PCI_D0 check that re-adds
link->aspm_enabled & PCIE_LINK_STATE_L1_SS_PCIPM runs after clearing
L1SS for !(state & PCIE_LINK_STATE_L1). So if PCI-PM L1.1/L1.2 was
enabled and policy switches to performance while the child is in D3cold,
pci_update_aspm_l1ss_saved_state() will preserve those PCI-PM L1SS bits
and pci_restore_aspm_l1ss_state() will re-enable them on runtime resume
(since pci_pm_runtime_resume() doesn't call
pcie_aspm_pm_state_change()). That predates this patch, just flagging
it as something to watch if testing that case.

Thanks,
Priyank
