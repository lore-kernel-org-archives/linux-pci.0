Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178316;
	b=u7rl349+r13iSolEYcZNWcDKF/OCF2x+YFInimr4fdIDKVqUBajurdt4jZ8GNEEd3aME
	 rwWQ8cEFFJo/DQP0LaztWGXYUrGZO28GgWTQUQaVro249CzXRYGuY48kudj1VFfIbh3wt
	 Brthp+MsEltKj/G0mdXxgzMsk0Y5odNB0UWrrap643YfPR+UHYNhZyhoc2OMr5Ovymwov
	 9R9eAEU2hB+H4mssWihVqgxG3jTUL5QU7WP70G4JqseRnNsazjmiiLie4oW3PSjioqFMV
	 J3cK0KIC/+ROmjqoYd6o7olhDjU/rlrDWjI3oIWziicG6MUSMNBd4Yl7YdNaweBUP3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=0lcDLuTHx5pLR/2GLA2TseWoJp6FVAONsjovVrndB/E=;
	b=xpU2Ow/TOcP91vA+m/HvN7TQgNMH7wz9c7r5oIPrs5e4yNdoIDbJ42a1HEDUwWzd3dr7
	 u2EnjF7u1zfYr/FwhonLIb7VFXKnrJpxAMBVd8zgtiGtLPl1b9u4MpnkrH9k5hogwYlal
	 sBhw43+3fVuSi//jxucpt1AncqwrnEs15sHeSgkn3aiWn9Uy4cYIYKOQ9ccCvBdwAcuUB
	 F3IxCwWYEjtv6/ByE1nppJ7kn2pju9zlhTCNC/MHjPaNjljsuI8Ob7FUZvug/HPePWfuh
	 z1VYTXqeIHHlt1fXkLiKCCpYBuLH1maJ9PuukqJZNQY0Ovq5ZyJHmk0RlNPdZf8BOJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UazwSY1k;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5972E606A32F
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5972E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UazwSY1k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0l
	cDLuTHx5pLR/2GLA2TseWoJp6FVAONsjovVrndB/E=; b=UazwSY1kddiOj8CEdm
	2iHXTOGhil1wjdNICAl8fj2BsIimSe0XdKT+6Vx+IdCIUarHaX0iaUdzmeTIxl6Y
	QrmO4sPDkfS7b/q/IBd+cn35QWIjjvQMpX4p8XEyMP4Jz7xLwSrbCvVU2/cj7lLO
	cVjC0KQPJunH6gNyjuqVSXP6I=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3vxV2gQ9rwSwRMg--.47385S2;
	Wed, 02 Dec 2026 10:24:55 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: bhelgaas@google.com,
	keithmo@exmsft.com
Cc: linux-pci@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH 0/3] PCI: cpqphp: Fix one-time setup and module cleanup
Date: Wed,  2 Dec 2026 10:24:49 +0800
Message-Id: <20261202022452.3910006-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3vxV2gQ9rwSwRMg--.47385S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtryUAr4rZr4xZFW8Aw4xZwb_yoW3Jrc_ua
	yrXF9rGw43JF9FkFy7trZxZrWrWFWj9ryxuF1jqwsxJw1fAr48G397Xa15GrWjgF4UWrn3
	CrnxtF48ArW0kjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_a9aDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hccimsPgXeIlwAA3i

This series fixes resource cleanup during setup and module unload in
the Compaq PCI hotplug driver.

Patch 1 clears the ROM pointer after unmapping it on setup failure.
Patch 2 starts the event thread after ROM and SMBIOS setup.
Patch 3 frees the interrupt routing table on setup failure and module
unload.

Compile-test passed.

Haoxiang Li (3):
  PCI: cpqphp: Clear the ROM pointer after unmapping
  PCI: cpqphp: Start the event thread after ROM and SMBIOS setup
  PCI: cpqphp: Free the IRQ routing table on failure and exit

 drivers/pci/hotplug/cpqphp_core.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

