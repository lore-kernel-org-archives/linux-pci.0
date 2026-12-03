Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305257;
	b=Qn/czJrogIB/+4H6KNoMatszXS5VgTLnIsTLIM5e7aJwtPJyLMWtrKCXhjJqpYmKDfty
	 bfWhb6hJpRS9ipsWKeyif9BfVpJwMFaMzg95JgQ0ZoZMA5XmoovLsViTHySs2K3/KMeXj
	 WDTpHCxEselOP1sK/eYJ/Y1FafEPodD/3jJ/8qdnhqh4uAonmO5FaHd6BEUTkAOlNRi4r
	 FEeGF6qJTOmYR92GwiADLfHgi1HJNubTfLQcqIfF44c96G9PVhbUe7tFGRisMUF0tQYe9
	 bwnj+Yox8Qmy/MicxgEKrZ3cTAzJbTnBXQaEq0OIYXR4PiAXF8khA31ZS0Orf8OO5dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305257;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=BlN/4gij2X9tAcvOVvX6eWbBBx9fHEeL/t/6Du/LMvU=;
	b=qXpwpePiSMo3H7G0abMLqyQWaFiDwp96/9lZ1P3IFTo9GLwEkl19ceOO5TDuT51P6sE/
	 3ur3ksCttRP8Q8AB5DYUDfniQNRJjVsoA4uCnlGlxfZ4XuvtDeKDPg73v5wjhrKbndDPU
	 RsIopayDGH8MGb7V9zWVV9BIpFTd9gZAX1WfUKdPzuUomSyo0qyUupSS6jk0dWZ4zNzA/
	 pRq9ZUUBR+rv5DNziVYjppEW6hDlw5CQNyQopon/TmwgDkqIJIz4GYRV3cd2HpOtFtSOD
	 O/VZe0qtrRVDgXK6rf5DU9BQSnwdlL47oztCWa9PRMeiiJnV5FhpB3ZFO11902Lc2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="eBwi/Z2Q";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C776A606A681;
	Thu,  3 Dec 2026 13:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C776A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eBwi/Z2Q
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6122F176C;
	Thu,  3 Dec 2026 05:40:53 -0800 (PST)
Received: from e134710.arm.com (e134710.arm.com [10.33.10.82])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7FACE3F86F;
	Thu,  3 Dec 2026 05:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305256; bh=ap5nRuRr84Cwwd6zes0V/QO/SwWymeeqixETAOdcabY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eBwi/Z2QVbqA8JG5FqT7oqfQLIiE/vEINJuFNApkyX5q+9KE95+YIkRDr3Ddal+vj
	 D4Rf/DA+eCuknbMrOeylPR5S1ZfwO7tDb1wd36kXTfaBEzxd7R3/F4Zzq5d1UE8MM3
	 699wiw/hyaKsn48Z5Eh71cEuB/hVp+/ctYVhtFGA=
From: Ahmed Tiba <ahmed.tiba@arm.com>
Date: Thu, 03 Dec 2026 13:40:10 +0000
Subject: [PATCH v8 05/22] ACPI: APEI: GHES: apply read-acknowledge masks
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
Message-Id: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305213; l=1188;
 i=ahmed.tiba@arm.com; s=20260219; h=from:subject:message-id;
 bh=ap5nRuRr84Cwwd6zes0V/QO/SwWymeeqixETAOdcabY=;
 b=4WGTjzpfGNvyCU4E+M8RuVYjaW7W1k+F1mfDfTYiwtuQ/FVDmANVER0AhE4fWOd8RL75m/4MD
 yWcKn5WDNzODdks+U2XQWCUryM5NFBCMF1ldBKpiU8TJdwDRf594HV3
X-Developer-Key: i=ahmed.tiba@arm.com; a=ed25519;
 pk=xVOtd+Qklh/4tuM3tB+BEZD4jj5a6W59C3KCNX6v7OE=

apei_read() and apei_write() operate on the value described by the Generic
Address Structure and already account for its bit offset. Shifting the
GHESv2 Read Ack Preserve and Write masks by that offset a second time can
modify the wrong bits and fail to acknowledge an error source.

Apply the firmware-provided masks directly to the value returned by
apei_read().

Reported-by: sashiko-bot@kernel.org
Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
---
 drivers/acpi/apei/ghes.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index dd3a698990e2..6344bfc15a50 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -260,8 +260,8 @@ static void ghes_ack_error(struct acpi_hest_generic_v2 *gv2)
 	if (rc)
 		return;
 
-	val &= gv2->read_ack_preserve << gv2->read_ack_register.bit_offset;
-	val |= gv2->read_ack_write    << gv2->read_ack_register.bit_offset;
+	val &= gv2->read_ack_preserve;
+	val |= gv2->read_ack_write;
 
 	apei_write(val, &gv2->read_ack_register);
 }

-- 
2.43.0

