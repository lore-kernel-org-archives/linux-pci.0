Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305278;
	b=Gv3Mz/vCl72lghOaWmKTP5rJeZxZ/hTNmOf58E/X40KCauSP+lBiRckaeXnN/XB2V+ZE
	 xK/jZ1gpIK39AbzT9lfEy/27D6lwaJKExiUiChVeMnPaWKbZGEo6zs9kbxOJDca8Au2o+
	 8Z9LwYnPeviZa39iOrSbBGN48pAE/Jk9LsPKRqWTALB1MXVrtSIaUSJ4C9u8gCfnG18Na
	 vH65vwRfhpezTLVNVROh8MIiq0HxDc+q5K6PvXUPqigosaHjN9djWLFViUgx2ZP/0FUJx
	 gz1OtPkj9gFUKfMtc033G7ryU4racWSyBDzzRhVbL3Yb9w/Ma9c+ZeYKHJYB8TiKvqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305278;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=cMqVqyoTPOSjUBM/EJoBiZ/y1ZVv6iSONbzGBQjxlwM=;
	b=vvUFLXC7J9Nut9YnxSKk0UZwJUMaUc7PiA0lHQrKDZLSCUyyGnIuLEN+qHNsZUrnU5dq
	 f9Quap4Caw4rj3ZjuJIwaODM6TBUtKNsoYKN+pfVpjSAKOQsw8jIp5takjs5LxXbEzd31
	 TAbKEilbsU8Wj9Or8d7DWZ7lPPLGy+zqbCTqXiaS9WQscOs+x6KHbzaTGwPlOFYM0mFtb
	 DxWUCkICXsdX79ydwzoJyeY7iHNwaSBnTQ69ZruYbgRQ570qxpok8KOi4X0om3dH/EsXM
	 oYDL5TICJ2+EcXK4PXJRn/haAESwgaEbzuljNebeA+HB68liQUaUsCXFygqsQLq0QaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=boHuoqOG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2436606A686;
	Thu,  3 Dec 2026 13:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2436606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=boHuoqOG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A2171682;
	Thu,  3 Dec 2026 05:41:14 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 768243F7D8;
	Thu,  3 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305277; bh=tz2Mx0w0DvwU0ZojoaADaemIuXVVwgWXtvX7gR2q9bA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=boHuoqOG3gy75abqNpTuMxhQpnGHoiLRZ+6t89LwlQ+zN/QBC3fcF2W0lhublKAfk
	 yDvkcrLyMnnbn6pLabzd6P3hUrhnUmPS46jdFpmv440c1538udaatWjfZ5eT599yFm
	 UhW70/xvI23LBNlpPuQj9S5OtpZz+VAWcEfCYif8=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:13 +0000
Subject: [PATCH v8 08/22] efi/cper: include architecture ACPI declarations
 directly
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-8-157aac88560b@arm.com>
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
In-Reply-To: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, Borislav Petkov <bp@alien8.de>, 
 Hanjun Guo <guohanjun@huawei.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Jonathan Cameron <jic23@kernel.org>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>, 
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>, 
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>, 
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Ahmed Tiba <ahmed.tiba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
 acpica-devel@lists.linux.dev, linux-cxl@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-edac@vger.kernel.org, 
 linux-doc@vger.kernel.org, pawel.chmielewski@intel.com, 
 rdunlap@infradead.org, justin.he@arm.com, David.Hu2@arm.com, 
 Michael.Zhao2@arm.com, icheng@nvidia.com, Dmitry.Lamerov@arm.com, 
 maciej.wieczor-retman@intel.com, sourabhjain@linux.ibm.com, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1069;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=tz2Mx0w0DvwU0ZojoaADaemIuXVVwgWXtvX7gR2q9bA=;
 b=ES5IrT0ZeF8BVpw/IT9dsrnzaB66D2aLz8en5WF/fqFW09kZt8S9IYZ8QUwG3XwFNThl8ny+W
 KZQ9ZylCLzpAO7j2l8KeeJJ8VISLzwV85hGb4K5ym9XZ5br2pP+Pkhl
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

cper-x86.c calls arch_apei_report_x86_error(), whose declaration is
provided by asm/acpi.h. The declaration is currently available only through
an indirect include when ACPI is enabled, which breaks configurations that
build the CPER decoder without ACPI.

Include asm/acpi.h directly so the dependency is explicit and the decoder
also builds in ACPI-disabled configurations.

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/patchset/20260708-topics-ahmtib01-ras_ffh_arm_internal_review-v7-0-8b3a85216cef%40arm.com?part=7
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/firmware/efi/cper-x86.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/efi/cper-x86.c b/drivers/firmware/efi/cper-x86.c
index 3949d7b5e808..aa9388284e65 100644
--- a/drivers/firmware/efi/cper-x86.c
+++ b/drivers/firmware/efi/cper-x86.c
@@ -3,6 +3,7 @@
 
 #include <linux/cper.h>
 #include <linux/acpi.h>
+#include <asm/acpi.h>
 
 /*
  * We don't need a "CPER_IA" prefix since these are all locally defined.

-- 
2.43.0

