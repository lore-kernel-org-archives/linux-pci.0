Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392881;
	b=litehcxKjTfyZXPxK5TmPYTzrCqYvL7sDTwj59+Yx/OoDa2gFbwJpxCH35mZ98Y/wbyF
	 Tmi3xZPVW7OmyzDEkKQ44lDWmjjjQ/Hby2RdcdYQ4JOGkTrryCwJF0xFc2ds7sAFW3YXS
	 GfbdqHiAGCoMU+QiRZPpZlX9KPzoEo/qGlsNjZ4kP61LUjM2VeuHNAxtYtuB09r1EQ6zV
	 DgFgpuuP6dH8Wp9fz7vKNpSIMOGey8cQk2ca2mIlWSHT2hLaXOftSIKrUBWb6s10Pd82X
	 b4zJKRDJXEPSP5bIH48BwA1n0QE0bE/V7dg+VZvM8bL7fZCg8rAIxi/Y4jVEqDxVm/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392881;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IPg+9QZwclHU5aZgp9J5kYBBoPLLrS3wBk03tC57IJI=;
	b=KuiDvfnyCWTvsPmHhUeIZY739Wdb2wvOmBYbq6DUJ2sLCgIYdwwjlU/Q5OUSI/Nn+Jgl
	 9UgXNDFtUjf99eIGK7m3dqXfouq0ua6tKnlbF8bfepY1/RCf6erzzQiK/3tjUTEor5vM/
	 FicxZUt9bxa3/AKkt/A/pAaGc9Mzb8imi13kOxfWek2Ta3VY/vp6nj5Y6mfKpEL5TdLFS
	 bG0WUM2hP5AYF5RBqeYeXTQgoGBERts7+Ua7sYTC5igompqPRXhTiOdbDQAs+kNfp1xY2
	 leIsDiJRZN24cpuQz+AylZWUT/WaDijvBXXBlZ3vzSz/u1Q7DNk1X2SiEiF6iwqD1WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si0mViLu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4526A606A32C;
	Fri,  4 Dec 2026 14:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si0mViLu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796392880;
	b=qFbRScoXTgfgRG7S7oRYDhkLyLw5Df/MRGk/CpXiBavsUBvrUqzkXUrdI5tk3iBIzL06
	 CMudZYG7t/xs0KdD6+HqUG9rhY6n+nfixbRp4XFwtzpvR9hJi17/TarY5GXyNHEgUqEGa
	 Rrlww7aluQ+dHUOCoq6Nyl2dkCSxs9zQE7zeHbaZwnSi7t4Ri2uvnkA+m8KFReECurU0C
	 eLbVXn3e83EDgDtYFR86ri1RJBojJ5pcoRgoyfN9dRNeukAJZMrZL+1BMGmpWkrphhnk8
	 JFBqWRArBiaqsLR5svyrW02TLhWdHm875rWHCiuVd3fVglczAspo0z+0AWNW+NffUVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796392880;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IPg+9QZwclHU5aZgp9J5kYBBoPLLrS3wBk03tC57IJI=;
	b=QfsAEk5ecjxM/Os36A9Km6TDnyBYQ7v9rOPOjq7rvv6i83/DhKB5EmSWzln7xZAk2IZl
	 QXM4eYXmlB5anUEHAtNHYPyTk57UxNBCiuxv/lGwcK4hv6nIDshtGUzKmaVQMweCTBHEI
	 aOTLoDGp9YuAePtTnLzNV1aEY4xA6pEtJtGQ+jrqqg1bK+chQzu2xUra6LKRaLUzvWxiK
	 JU/xybfzdxsZaYpj82BxRL0zrFm9Z9yCksMYSgtUWrqLGJIJJHLvPkuUClk3ACsUue5xx
	 EEb6ACpmTB1GlU75akHL+Ah2SptKt6xX4wEQ7RCGTbJDTC27H41lp3pR4ZkGDiBCiwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0C961F000CE;
	Fri,  4 Dec 2026 14:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392880;
	bh=IPg+9QZwclHU5aZgp9J5kYBBoPLLrS3wBk03tC57IJI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Si0mViLuCA4BNe4RCUgifarhqXjCK68U46/vzB8ZR5lwlqa/7yFFMcfI4EpOVEgxY
	 KAtQtEZzr4YXG2/GsU8a1Z/zveFCbCIpsorL8bTDOhifXXcWDU1TRZ/j74/hc94bso
	 HgKZOVtXdEkTpDRJ3MB633L0WzEVx31oUTIhF2XI5ybslwpVebJ5U0KMaMVplu2E9E
	 XdcD4kbAnVyqTXd8oKfkHAjEN5p1v6X2ns0TzYQN0vbqxLaqI5jGMlknaN4tn2CKk9
	 ZTQi9uQL4VNCOOU3stHXDFkj0bCIr7obNaL9kfXWg/ePhDjIZMsblmMzm9ZTHY+rUj
	 sX2/HCG8fXI5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35B224DB1B;
	Fri,  4 Dec 2026 14:01:19 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Subject: [PATCH 0/2] PCI: endpoint: Add a generic PCI Endpoint Controller
 driver
Date: Fri, 04 Dec 2026 19:30:46 +0530
Message-Id: <20261204-pci-ep-generic-v1-0-30c0e44e170f@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE1Cib+riAVjylhU0yIScXfF8
 lu8d4FnJ+yhiS5wfIiX1QSkcQQ092ZilDEYVKKKVCUZWhJkixObEBJmlOu8Lmtd9RWEyDrWcn7
 Dtvvt92Fh2t4L3PcD45vsYXIAAAA=
X-Change-ID: 20261203-pci-ep-generic-3c4f4979f8a8
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1512;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=zTfK1JH7yifuCLGrPEFRoqMCJfv7X/Zh3hiV0ZjNgxc=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrEsesjAM/dLnyd9RXYuqdK2tKOYlcR3ibTF7xf
 ubrdOGJRVSJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxLHrAAKCRBVnxHm/pHO
 9f/2CACLpZw+3tHhdQT45S76OFChMyXsDmnQDlSbtE0xvgizB03YQGekA+Ft7u0y+DXsp+tzLIx
 vAQd4mP3yaFP9Ziu6icLUTp8AhHbaU/A9AJzKan1wbqRw8w7IO4B0aa51/VbziN1kugWAkXn570
 NMSr4HNcBfH3MRM7acnrdeObSQB/2E4sDZaU7W+S7bJOOEjk8M5WHD9nu9JGh6RgqUmWghatcLo
 aN39TRxZuWPNaR2ZCQKpF/UjbVsikkhVwQCExIVCX4ySPfilWeLLckeyq/zPt6DcI8UYeGe268/
 PyezNipod0QcJqiRYWSRoMxsTp8vqaHCkV7lMbak5KAR5SL9
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com

Hi,

This series adds a generic PCI Endpoint Controller driver for the
firmware-initialised and emulated PCI Endpoint controllers. For a firmware
initialised controller, all the resources such as Clocks, Regulators, PHY are
configured by the firmware. So the controller driver just need to program the
MMIO interface to configure the controller.

So this driver fetches 'ctrl' and 'outbound' MMIO regions from DT and configures
them based on the Function driver.

Testing
=======

This generic EP controller driver was tested with the below QEMU patchset:
https://lore.kernel.org/qemu-devel/20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org/

Instructions to test this driver with QEMU is provided in the cover letter of
the above mentioned QEMU patchset.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Manivannan Sadhasivam (2):
      dt-bindings: PCI: Add generic PCI Endpoint Controller
      PCI: endpoint: Add generic PCI Endpoint Controller driver

 .../devicetree/bindings/pci/pci-ep-generic.yaml    |  48 +++
 drivers/pci/controller/Kconfig                     |  12 +
 drivers/pci/controller/Makefile                    |   1 +
 drivers/pci/controller/pci-ep-generic.c            | 387 +++++++++++++++++++++
 4 files changed, 448 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261203-pci-ep-generic-3c4f4979f8a8

Best regards,
--  
மணிவண்ணன் சதாசிவம்


