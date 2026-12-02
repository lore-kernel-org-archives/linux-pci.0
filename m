Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179567;
	b=2f7RyZQu8hzOi/97uBJH9bG2Q49LWXQQiHu1Z8w43t9o8+cTBBs+EdH1rSzsISWk/0YD
	 Ua1AiKARp+uLHKgM9AE1fnTt7FOsyZQOXUHYt7pN8LAhCy7dJoSGgjSO0483QBEwxyNOy
	 pTiaFpDbNnaMkFBXuGGtK00j1xcSGUBto9YmOSkVCvpa64hCOAlu0qh6Qh7MECR5P4MDA
	 EehnOpDx+wR0xj3kTVyJzv7PHzqxRldzhOut51Hkyr0PNiZs+uuXYg6OgxIDdebMj6eD1
	 wQrq+mWV/tsTsPVEHjJfbkd3NVO9ldegLF4OYhbzFJzXd288GIu9K/nEg/WCVeF9RPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179567;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=n4TSmuW5D0r42aehZDGa9wMfstXnynff28jSDoEwH1U=;
	b=K3JkJ9Err2NlpQeTw5HnN4XmZOa0YqIBb+UAz/yNNK4B7gR3Tk69v6pk4941T5UNXSeF
	 nfEh24XpANCc6KROZOHS3A7dHMsrrK7CdqZ1DGpyOJUSrznfKT433IIruI9TuCbjNmOeU
	 anrBN3cHlQtjzIXEPsKm74njmtGz2zx0CIHdKb+t7seZ8y9mGBhHvDfJVo/oD0942QS4s
	 3wzrRV+9NhxCyXihh5qshd/brhJJib0Yb0s147RsNGvmb4EVX0uyhcj1/s0S8nQ8HnV0p
	 BJNdWmrzetkZL17UBGcjadMDG7dREILOW/RV5MZzAev5Rtyr+ZLiqBfUf70X0rfSeIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N+eEPYOJ;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95917606A31A
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 02:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95917606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N+eEPYOJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=n4
	TSmuW5D0r42aehZDGa9wMfstXnynff28jSDoEwH1U=; b=N+eEPYOJPpGJB3htqG
	CYQTkNutQjF059V0i+kRe0gvAL8z9OSst16rOlaMwb2rgPtKop5atquo0ixXV1MK
	12DyEqCRzX0VA7J+I5XGZwOUrdkDYXpx00udaZOw7oD4yD7/+XJXVUevE0hXnpVi
	Z2Rhn75VlzapTIH4GDxLg+D/Q=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3uXFghg9ryXilJQ--.17102S2;
	Wed, 02 Dec 2026 10:45:54 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] PCI: ibmphp: Free the EBDA controller table descriptor
Date: Wed,  2 Dec 2026 10:45:46 +0800
Message-Id: <20261202024546.3928930-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:PygvCgA3uXFghg9ryXilJQ--.17102S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF48tr4DtFW8JF1fCFy7trb_yoWfuwbE9w
	1UKF48Aa17JF4DKr45tF4rXryfCayrXrn2ga4IqF9xAayIqa13AasFkr98Cr1xCw4UXFn5
	ZwnrtFyY9ry7ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUjZqXPUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QJYxmsPhmKn+gAA3s

ibmphp_access_ebda() allocates a controller table descriptor that
is retained for the controller count during driver operation.
However, neither the initialization failure path nor the module
exit path frees the descriptor.

Free the descriptor in ibmphp_free_ebda_hpc_queue(), which is
called on both initialization failure and module exit.

Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/pci/hotplug/ibmphp_ebda.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/hotplug/ibmphp_ebda.c b/drivers/pci/hotplug/ibmphp_ebda.c
index c1939b88e75b..2d728f58c05c 100644
--- a/drivers/pci/hotplug/ibmphp_ebda.c
+++ b/drivers/pci/hotplug/ibmphp_ebda.c
@@ -1053,6 +1053,9 @@ void ibmphp_free_ebda_hpc_queue(void)
 		}
 		free_ebda_hpc(controller);
 	}
+
+	kfree(hpc_list_ptr);
+	hpc_list_ptr = NULL;
 }
 
 void ibmphp_free_ebda_pci_rsrc_queue(void)
-- 
2.25.1

