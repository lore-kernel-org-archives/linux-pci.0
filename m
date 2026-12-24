Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156031;
	b=T9nW4nTARmgeb1QSW0WkMeLEhrNw5QylVwE1xd9ayE8yQcPamZ0RZlQDllIGt+Szctme
	 NhXy4nPfvsFzeMBwwn6mRkhyuto4sVhbfnBUfwUJ9+kRUJIKX2ScmXlkEPRgud0EFKvx/
	 IOU76562OAgRRt0wRPY6pO3ZWE7IBsf4+i7mWj5vW1dWNDUQYtsk2+G17+76rKHsLOov9
	 1qIsMxMGBwm7h7PnxR9qct2wPdo5cCTb1A7Rf8ndvKb8xEDG/nhTGXctMtXpkjCRyeqtU
	 h2pRd05Ph8E1r8L8Qb8YsEAcbw7VzbBLPwm5WZH3UV9LUUMp+yfFgTocB8fhD0h3+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156031;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iRlZ+o8OFzSwLZ49ugnq4gwZ+PSaYInUUQNw6+ZUtS8=;
	b=22BubKA8j2bY95PtwkYHrW39jug7vYaI6VMsFMLuzBcmCLqWvPsC24tJVXkQzMJmj4Sa
	 QAYwpqsisnZfj1fk0SrDfJc+QdzxUO1CiEnllgQ15dafoPOKdf3zMRFX5E7CqRGWok0FW
	 SJSi8hnaeoCH+olDqUN5m5c8ON2fMVAqtHqqKCpglIjb/ZnTuIO0iUc6kZVsG6oGXFA0M
	 UgNdMMCzl42v+npHJxpDCAg8b9bL+KIaS7SPMn5Po7eLPstxGPp+/d1BQQpvFKyNyOtzZ
	 xP8/k/OREgc0CoUzHbFabL02jzXZnS+POZMMiePk7mBKBtkDibAl4xgbr2LZ2k1gCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fmXXhrJ+;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FC0606A31A
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 23:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fmXXhrJ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iR
	lZ+o8OFzSwLZ49ugnq4gwZ+PSaYInUUQNw6+ZUtS8=; b=fmXXhrJ+exTq35qOVY
	Sq9Hayj5gIKmx7jPxfmcGGoBoq/UHTCUwWNyUknxiaxh+bUescNjdtpbSCnFc+EI
	Sa7sRQPPQkWj+h+ikk3wtjQdVl9nnoHZGVzLQtXuOI3Hs3+8Jw9YbXlGiw6psBlz
	v5qHjoviTd8T2wcd3QHph4J6o=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnoaGeri1rh5DzNg--.32671S2;
	Fri, 25 Dec 2026 07:45:34 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jdmason@kudzu.us,
	dave.jiang@intel.com,
	allenbh@gmail.com,
	mani@kernel.org,
	kwilczynski@kernel.org
Cc: kishon@kernel.org,
	Frank.Li@kernel.org,
	bhelgaas@google.com,
	ntb@lists.linux.dev,
	linux-pci@vger.kernel.org
Subject: [PATCH] PCI: endpoint: validate vNTB memory-window indices
Date: Thu, 24 Dec 2026 23:45:34 +0000
Message-Id: <20261224234534.2358122-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDnoaGeri1rh5DzNg--.32671S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrWfJw4rZr1rAr1xtFy5Arb_yoW8Zr1fpa
	9xCFZ2k3yUtF4UJr13XrWkuFy5uanY93y7Jr9I9345ZanrGF1rCa15tr15trsrXrWxX342
	qFy5Xwn3XFyUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQVy3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzx-4B2strp96iwAA3p

The vNTB command handler uses the host-provided argument for
CONFIGURE_MW and TEARDOWN_MW as an index into vpci_mw_phy[] without checking
it against num_mws. An invalid command can therefore access outside the
memory-window array.

Reject out-of-range indices in both command cases and return the existing
command error status.

Fixes: e35f56bb0330 ("PCI: endpoint: Support NTB transfer between RC and EP")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: QEMU/KASAN KUnit: valid configure and teardown controls pass; U32_MAX faults in the unmodified handler, while both invalid commands return COMMAND_STATUS_ERROR with the patch. The production kernel build succeeded.
Patch and validation summary: https://gist.github.com/shaos26/c7bac7b45fd127e2869364448c076da1

drivers/pci/endpoint/functions/pci-epf-vntb.c |    8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/endpoint/functions/pci-epf-vntb.c b/drivers/pci/endpoint/functions/pci-epf-vntb.c
index 42a3e106c6536..8908b9dd1b026 100644
--- a/drivers/pci/endpoint/functions/pci-epf-vntb.c
+++ b/drivers/pci/endpoint/functions/pci-epf-vntb.c
@@ -364,6 +364,10 @@ static void epf_ntb_cmd_handler(struct work_struct *work)
 		ctrl->command_status = COMMAND_STATUS_OK;
 		break;
 	case COMMAND_CONFIGURE_MW:
+		if (argument >= ntb->num_mws) {
+			ctrl->command_status = COMMAND_STATUS_ERROR;
+			break;
+		}
 		ret = epf_ntb_configure_mw(ntb, argument);
 		if (ret < 0)
 			ctrl->command_status = COMMAND_STATUS_ERROR;
@@ -371,6 +375,10 @@ static void epf_ntb_cmd_handler(struct work_struct *work)
 			ctrl->command_status = COMMAND_STATUS_OK;
 		break;
 	case COMMAND_TEARDOWN_MW:
+		if (argument >= ntb->num_mws) {
+			ctrl->command_status = COMMAND_STATUS_ERROR;
+			break;
+		}
 		epf_ntb_teardown_mw(ntb, argument);
 		ctrl->command_status = COMMAND_STATUS_OK;
 		break;

