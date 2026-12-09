Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798841;
	b=Jz9t/X173SZQvafyBwfUorBboV9gDFMC07GwLDvp54uU/kRtEsvfJTf2NOZdbU4LIewH
	 Qpe+89ZTZWrjjT0JL0ZSqaPd5RhayeEcjSqeZ9nNP4UDNeX4R53j5xucXnXHVCg4DS6oP
	 RvFGW/hLlAzMgBiSkpQYg9j6neC/nDK5tYo4ZmSBWUWf9bulD/x/uoHzZjoSVtnNTjVUV
	 s7+bd9U7ISYaQoVWpSTOI0zJDfq2kfDqyr+cxqDqBVBLsMznBJbEEoiingClslc1x1RXo
	 rvGlyOeIisHIOcYSBdG8+zYdS5BE+Kfyml5RFigm3UEn3bTl9x9V6sZXK1hNYnaf7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798841;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=cbifz/n7OJP+M9WxKTWYgdlmCG4U9nHzrXeRYDUWSyo=;
	b=qjVepyrCQvxwnQJ1mFhAXy23OA4s55nLtZ7mg3LH8TN3ghJhA9Oa1V5In9kDNh+nOESj
	 oxa0NbfQpt0WwHGeUYWu/OaHUEzi5x8EgygdIMNTjgCq0lB+MAr8ofYy1RBFdQPO2ITr8
	 8IK1/Z5K0VH9bbBX/dGzFeMnmNBraXpaR5LHQHhQiuPwkfR6DcHestJCmF1V9AUJAhZLN
	 3AhKROqhP/HMHHojZemAMJmzpFasOI7UDIlnygyLyPQ0epUD/E4M2J3q17MQBGdQVYbgn
	 inH3r2BXmDwU0flT2+yUcmzFEKJQl1yCy0q1EHI3SXkNi1f8b/pjPyyYsi8elmLUYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=ObsNUC03;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id DDDE0606A31D;
	Wed,  9 Dec 2026 06:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=ObsNUC03
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, <linux-acpi@vger.kernel.org>,
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH v4] PCI/ACPI: Initialize the handle in acpi_get_rc_resources()
Date: Wed, 9 Dec 2026 14:46:57 +0800
Message-ID: <20261209064657.2127-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc7.internal.baidu.com (172.31.3.17) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796798830;
	bh=cbifz/n7OJP+M9WxKTWYgdlmCG4U9nHzrXeRYDUWSyo=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=ObsNUC03HZHsfbt9TKKHDoIKDWUjtbINk0A/zUjVEIoXFpowXxALSRUYGMpLcgSAM
	 KCUukNBOVbAyY0TjqYOMKh8sHN3lrjtNoMLoy0k+2d+2IOlUrHr12QQ6NTSsxoDRum
	 kDu3u9FN3UkGXVLmDCnIvPWmOD/ZchPYdtQghUSFUcI1wG13H3xuT53RPncTO0OePl
	 HY1vr9eQWXbkZUHT/mxoxeFbnFfG7MwsYJ8xvBZ7lVJ7XA20j6gD0E+QYL6KTeciTn
	 9iIO3Vr4wnDFs1uGBoMxtg8QKQj7nsg73PdnPRfoLexZ4VHuO8VVXhHjFvLZA7ErFA
	 Lw7GBqHkxKz/Q==

From: Li RongQing <lirongqing@baidu.com>

The ARM64 host bridge drivers for Cavium PEM, HiSilicon and Annapurna
Labs use acpi_get_rc_resources() to find the ACPI device describing the
host bridge registers that MCFG does not cover.  It matches by vendor
_HID and by _UID == the segment from the host bridge _SEG.

If firmware provides no such device, or one without a matching _UID,
acpi_get_devices() completes the walk without a match, returns AE_OK and
leaves handle untouched.  acpi_fetch_acpi_dev() then passes the
uninitialized handle to acpi_get_data_full(), and it is dereferenced in
acpi_ns_validate_handle() while the host bridge is enumerated.

This is an expected failure path, not just a firmware defect: Cavium
falls back to computing the PEM resources on old firmware, and the
HiSilicon and Annapurna drivers should just fail probe.  With the stale
handle all three crash instead.

Initialize handle to NULL so a missing match is rejected by
acpi_get_data_full() and cleanly turns into -ENODEV.

Found by inspection; a zero handle is rejected by acpi_get_data_full(),
so builds with CONFIG_INIT_STACK_ALL_ZERO never hit this.  With the
default CONFIG_INIT_STACK_NONE the slot keeps its old value, and with
CONFIG_INIT_STACK_ALL_PATTERN the oops is deterministic on affected
machines.

Fixes: 169de969c018 ("PCI/ACPI: Provide acpi_get_rc_resources() for ARM64 platform")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Acked-by: Rafael J. Wysocki (Intel) <rafael@kernel.org>
---
Diff with v3: Refine the commit message;
Diff with v2: Drop the explicit "if (!handle)";
Diff with v1: Add the Fixes tag.

 drivers/pci/pci-acpi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/pci-acpi.c b/drivers/pci/pci-acpi.c
index 1150f2f..31e2096 100644
--- a/drivers/pci/pci-acpi.c
+++ b/drivers/pci/pci-acpi.c
@@ -82,7 +82,7 @@ int acpi_get_rc_resources(struct device *dev, const char *hid, u16 segment,
 {
 	struct acpi_device *adev;
 	acpi_status status;
-	acpi_handle handle;
+	acpi_handle handle = NULL;
 	int ret;
 
 	status = acpi_get_devices(hid, acpi_match_rc, &segment, &handle);
-- 
2.9.4

