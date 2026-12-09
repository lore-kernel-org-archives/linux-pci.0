Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835803;
	b=Knkow0RIXUc3UBwMJy0Y2V7PcAyucCgbKO0LEK6UqoICyVaep15XmxA+4YBTQWpy3AaV
	 unuqP/zvgvCXeaCrac+uOS9Yml/ACZNZ3r1gsJIVdjNkm98MPrkNgtYOLUvYeeC2Tjfv/
	 eEYbswFoddFKoI+ST7I2IWz8UlJp+7yREuRE9yVkoDZUOgib2wqql3cj36jJuWx6m0a26
	 lTjifSkqPkxBPYhGpYJnMe71U8CTUxhYjQp6mhXsjRx2l9MtR5QRS41SV18HA1NftqXSP
	 UoKBO776+2oS6MAvWS89v0Jc0ihPjpb56+W+/uLyymhrHS3vSFOJ7vHVQu9aEzlqCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835803;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=prD8iGtltHATV6/ww2k9RjZoktXjDreFb1SEp0eIS14=;
	b=OiPUzrcNOrwVN/aLK4Cl5sGUtBXpWt5pv91F0Yy8qFXIR+KNdsJZ043vfPbWA+Kwj42I
	 i4J1Y6fIPgC4c+7VLVawL14bCnFUfa9ns1btaXq5L4q79/WCAyu89NcytFv4ZkygqfeZ/
	 vGWvuqgMws+TXMWJtihngnVnWJDQsTzf9RGHWGVCs9skc7OVvnCK43HjTRvgchVGJ+IeS
	 kn30FE/5w0ny3h/NZpTDSrm/kuDk0MeSSdghC5POw0OdxCheGM4t1BBhopAd/4qt+sESo
	 OW3l1wBbJGT5DDhRsTu9gVnjhymxC0myyrodFpSf5PRmVReyF4+OFc/sdtORXD6rEUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F168E606A330
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 17:03:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0D5A1F00A07;
	Wed,  9 Dec 2026 17:03:20 +0000 (UTC)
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
Subject: Re: [PATCH] PCI: mobiveil: fix device node leak in
 ls_g4_pcie_probe()
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Yuwei Chen <2522445001@qq.com>
Cc: Hou Zhiqiang <Zhiqiang.Hou@nxp.com>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
References: <tencent_ACBAB383CAF35D4851FC14E0EA5BB7649208@qq.com>
Date: Wed, 09 Dec 2026 22:33:16 +0530
Message-Id: <179683579693.82809.12750561935570257663.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=583;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=OWLnugU5VbdfAih2u61M5YcypzSsCSc64h2krwTwuEM=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYnXKGf+xPYDVeOlhz+qWWXN8oXhdOha9V3zK
 9GF+trZS0mJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmJ1wAKCRBVnxHm/pHO
 9X6ZB/4i4ULf1+dX+1ISbI6QneMDqkoFJsP7IQ3D5lHp8Z/qPbBEX0JkOl7wgocyFOLbWX/hpDK
 bH+qjjufHexRW0SnAdhPXffALRM5OuoUezNU5qcK+xps/kr5j86vPZ2I7UbR8C0WDk06yACMjcg
 yEZwhOibTfO6XiAia47YAfkpKjalgmin+DqYV4w8OtcNE5gc4DUjXWX3hyixIemCx5SDHk2a9/4
 sAtA4yeh71wmhm11SGDx2+Wob/MSHEs6AuI3A4/pLjZ0ktAgqMUsmsa06tsqGFbNCuez2r5aizv
 nWUZNJnHixJwUsap4EgC9ytca6ugnS3K76nIs0Rm3PMuTW4f
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-03 11:56 +0800, Yuwei Chen wrote:
> ls_g4_pcie_probe() calls of_parse_phandle() on "msi-parent" and uses
> the result only as a NULL check. The node itself is discarded, so every
> successful lookup leaks the reference.
> 
> Drop it after the check.
> 
> Fixes: d29ad70a813b ("PCI: mobiveil: Add PCIe Gen4 RC driver for Layerscape SoCs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>

https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=controller/mobiveil&id=4c29bf8cbbb9cf34b7a4ad112448125cae71aa75

- Mani


