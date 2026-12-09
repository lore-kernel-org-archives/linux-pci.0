Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802138;
	b=29PEZU426XzEmuuG79OnYw9qEDhoul5kqL4LOh7DrDbxV77G5VR/LLNjPBNwkGQA7Ooe
	 kiE55BCRw5iFj9hypU2cNHq7OdqXLTgBjnPtMXIJaKWmBmuOTdZNGK/n5r8r+7dnkO1B4
	 9ejgYVIV2PiaHXWZK2GoROTeEb+7sZtgpjNADkNav3s393ewO7BIqXRCQvaWMQdh6Tgyf
	 Zo/0z2aVwiVVt1ULVzAvYilGbvKoHbIuXVSLoq3eRzgCCvYdI35Z352+RNn9gEN/ye39f
	 3y+FapyG7eJaCTQGboRXGe+nACecr0V/l5IzjyrGUyn9ctYf4/OrsxGH/On+dWf2a+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802138;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vQeaxXmsOu1g2Tetyy2uWhJKgTtR1oMHjQnkNNNgsmk=;
	b=E2JOtW2sYuGL6k9vdw2kpY9pZoP8D5Bzv0o/9q65KQ7wmrjlIfYkBHXIU5BbaeHf1OMW
	 E2SW72sP1WT0wcVlu5szn85uGoJSMQ3+iy87qpak7mnIE8OxDwWRHPjIOi9/pK5LpZVAq
	 c0ffYMvgkGpF38DFgXEteDnNOXZa99YEKbGsjAaVl6iA16f3ReEQYDEyooCaQFxv3NXeO
	 2+uZtD4Hi+RBBH2L/W33hRUDsa/dIw/RWwsciYxLWw7mEhqhnh/SYjQQR0167fH1lDn9I
	 nzTr1rR8RVJQq7jbXON0HLVOspXvMk7wfP3+wSSF/nskJckVtPDw7fJGlxfg8l3wIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C7B606A31D
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 07:42:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6CC1F0092B;
	Wed,  9 Dec 2026 07:42:16 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: Update saved Max Read Request Size in
 pcie_set_readrq()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261013195307.181647-2-cassel@kernel.org>
References: <20261013195307.181647-2-cassel@kernel.org>
Date: Wed, 09 Dec 2026 13:12:13 +0530
Message-Id: <179680213316.82809.14193367216794525193.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1282;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=MGzC3TRNPUuXe94lTCBFThIqI7nuCyWKYypEXL/x4PA=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGQZXPXxI+fKH48q7xr/H+clejMijCjfA9g2Q9
 YfW6L3KBJmJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxkGVwAKCRBVnxHm/pHO
 9ZUxCACdOymWLbPBQlLffplavETTmdwJQVFLH3+HQ9O015JIGQZ0IYxVONdweG+KSw4MCq+Iket
 cBUsJgmTpEVWITf3C0hq8xp0ooFNO08NaICYdOEVvpQJSlcQ3Gdi8zuTETXHxaR47VhqkIVpI8h
 JeS1BJYi9eq1SB7fIrsl8XsgwVhgyiAKocYgMTNbsALvCMpA9q3FswNrjCrKZwMz5aqyNIKTvZK
 VwTf6yTJsgXjXtf3Xtet0QO/Z0//doVZhqIexL+Suo3uW1zBK38ZzkU6opIRnutTS3Vjev01ACf
 dRwApBxT0LvHt5wSH2xdpMWB2tD32R824vwGwqdnTnAE9oev
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-10-13 21:53 +0200, Niklas Cassel wrote:
> pcie_set_readrq() changes the Max Read Request Size (MRRS) in the Device
> Control register but leaves the copy saved by pci_save_state() alone, so
> a pci_restore_state() that is not preceded by pci_save_state() puts back
> the old value.
> 
> Since commit a2f1e22390ac ("PCI/ERR: Ensure error recoverability at all
> times"), the PCI core saves the state of a device when the device is
> added, before a driver is bound.  The MRRS is usually set after that, by
> the driver or by an enable fixup, some of which limit the MRRS to what
> the hardware can handle, e.g. quirk_brcm_5719_limit_mrrs() and the
> keystone and Loongson fixups.  Unless the state is saved again, a
> pci_restore_state() after a reset, e.g. in the driver's ->slot_reset()
> during error recovery, puts back the MRRS that the device had when it
> was added.
> 
> Update the saved copy of Device Control when pcie_set_readrq() changes
> the MRRS, like pcie_set_mps() does for the Max Payload Size.
> 
> Suggested-by: Shawn Lin <shawn.lin@rock-chips.com>
> Assisted-by: LLM

Not needed anymore.

> Signed-off-by: Niklas Cassel <cassel@kernel.org>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani


