Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958863;
	b=Pk9q7ya3QWzZQp2ikfPG4yC15lvrYjZhCZHik+ttOARRA/Y9pkvd/AdT1QI0Ah8GuhsE
	 7atUKwquEko0yEsB0xBuk8hJpOUKfwlCZgIiLZ6trtFnfGHYF1ElMIuh414b8ViPWJnNk
	 IJ1U06731RChNph58WY/jnq3ZYgz/tBZkgQWHSOJQab7luli+/Y2TGC6cl19io4r+i8I0
	 phVCvuAx3IkuDbov/7pk0qNO6ruXsT07iaBVvkXt68hoTfOkV6f7hQZMSPeFBoGxv1ZdK
	 t7rM7ZaKSmkm0oShpDaR+eQgXYjI5KrcgUV9DkgqrozjlF8A625xoWo/zlRBbhzJHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958863;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=ASAkOpnjYJ43XGgxvejQtafeL3YJExZBLzwCFEHYUq0=;
	b=Q1hkSbjOQe0xGMbDa3eT90ueKZ3NQdH5D9dWPq9aq73OH8HOt0u/syZpIQf5v/swOnXN
	 4E+umg0JeNIJX7dCB2KC9bwZ3r62LVuqI+3r+x2AauMx4esXQKZHoo1hoG+gA51oJoQbs
	 8t7A/HqrxWzJqs8e9PyzSKksrKvQ+mzAOydQPVYE0RpsZOjwkwzT1x2X9kuthtm4mXep3
	 nzHHXxggl0Wrc6C+h56laLtbL31bxOSrdGJETtNlyf/Kockbv4pdiweZE/n3thhPPmBUB
	 J8gL0bLKEvnELpGgRaCoa4epQOu0ft7tvbsf82TZn+s8GLYgY/tw2loEKqiNHH0GYog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b="g8/Pbx1m";
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80965606A31A
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 03:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80965606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=g8/Pbx1m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796958854;
	bh=QJ1CQkgB0ELQffmpH+kGLXqoYJnx0NLVjYZPpzcljuE=;
	h=From:Date:Subject:To:Cc:From;
	b=g8/Pbx1m1/DE/8NMFW7s88hJjuK3SQFqNasGSi2krtCay8JY+zudyYNLPW9vwWj+Y
	 CmdaRB9gvVyFdQYOqhTy6q8QVe/Xj/GokOieuNvYzZsYrAb1kiT/17ILXdFv2ACAy3
	 Q89rBN0DcteZm+M/v9me9yRf82RbQRaEl54hoa9t6/3BC+lfbfGBCoyZAyHezS03PC
	 6dDqm9HM9fkSGJSkO0fwH9KCLEJEncR9+PQhjAWIHqOn+zt8UadiLNb0s68dfcKCQX
	 4PgvarAvKRmQu49CkVW5VBCa+K4x8Ru9+k3CRwUaa8dhErGe3JF7fcy4baZNPW9jgv
	 Q0qExHmegnurw==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 0B7C11C01E4;
	Fri, 11 Dec 2026 05:14:12 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Thu, 10 Dec 2026 22:13:53 -0500
Subject: [PATCH] PCI: dwc: Fix extraneous '\n' in dev_info() message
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
Message-Id: <20261210-dw_pcie-msg-v1-1-7022489631ad@rendec.net>
X-B4-Tracking: v=1; b=H4sIAHBqG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3ZTy+ILkzFTd3OJ0XZO0VGMLs0TjFEsjSyWgjoKi1LTMCrBp0bG
 1tQA6s6bcXQAAAA==
X-Change-ID: 20261210-dw_pcie-msg-4fe386a3d929
To: Jingoo Han <jingoohan1@gmail.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

One of the dev_info() messages related to fixups has an extraneous '\n'
in the middle, which makes it look ugly/confusing in the kernel log. It
is also inconsistent with the other messages in the same code area.
Remove the extraneous '\n'.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 drivers/pci/controller/dwc/pcie-designware.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 12f102f48d5d5da379abf106b4748edc55b54766..b34ed7c0fcf3889cdd603a547c50c74454e45b68 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1351,7 +1351,7 @@ resource_size_t dw_pcie_parent_bus_offset(struct dw_pcie *pci,
 		 * Log a note if devicetree didn't describe a translation.
 		 */
 		if (reg_addr == cpu_phys_addr)
-			dev_info(dev, "%s reg[%d] %#010llx == cpu %#010llx\n; no fixup was ever needed for this devicetree\n",
+			dev_info(dev, "%s reg[%d] %#010llx == cpu %#010llx; no fixup was ever needed for this devicetree\n",
 				 reg_name, index, reg_addr,
 				 (unsigned long long) cpu_phys_addr);
 	} else {

---
base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
change-id: 20261210-dw_pcie-msg-4fe386a3d929

Best regards,
-- 
Radu Rendec <radu@rendec.net>

