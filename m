Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701913;
	b=DsQvw21W/uHGuuU3/mEQI9QK5ssr8UDUojFpvyGUpkkNtL96vpKIQKxIYF0aErGtZuMF
	 3DQSwaY/cNL21kqSG9X/BQJzqSrIuCaQYlrnygOW3YLGwIjuPB5S9mkvoHC+lr1qF0XHm
	 55UFAVXaXNOfdXbkkDEdz3rlkJWmAZeCUTTf8pF4PqOg+tSlwWq+xwpeicvidGwzzBCaK
	 05xKu4PtXnaldTRPYuFbG2wM7NPWyvs66J+LxUK94MtFXlalamMa5UW7iYzneMXaHOurf
	 h6akV4zRA+/+baTIhB3ssEzhYLl85kzkWfnvwQI3I48B4BxlSjquakUugqTzJSns99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701913;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=3Oz4OAjTvsrT4EBiYPjG093pTu4Z0egWNkgzdF64iPU=;
	b=GxRmebXdx/gA7A7f8acCrhsGry/C6IQshigLPSiNP5EwGy66FH+FEEbbiC1vZqq9/KcA
	 rhrnOg/kLOeO+BYFQphy5sIZbcAgBxrqh5ey1vr9A6+Pp8gXEgKw4ru04mon84I9e3V7P
	 BjGI2j2KE3qglGUkiyy1rxUssvvKQklP/2rBh/Wreh8mNvom5Aj2PRmnq21lseKGx7otu
	 0s1ZwHuZF2A1gZsd+ewGYfyA2pGq2APljImPAb6XTjdl058+o2gyC+c0qAX+swbEt1PAT
	 c1kQMY62IQjqY72EgXbVG8Ze4fvLeZmsxYUbhfs+rtkP3eIYsnM9+s9NxychDyNzHLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FVjRbd5q;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D294606A689;
	Tue,  8 Dec 2026 03:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D294606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FVjRbd5q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3O
	z4OAjTvsrT4EBiYPjG093pTu4Z0egWNkgzdF64iPU=; b=FVjRbd5qXZKXFPTxhF
	Xf1IPpGmCZxMXG0R2vvRdi4ZV4f2ZF6ERFwmruCtK4b4SfubY73YbDccXcN5Gi8r
	JzGm7yqY/zFC79Y3ckWp+/GzOOfM81mKnOThsWpAyYuBUBbO6nlnFzSyL+s1KRms
	1DVIAggiVw3hb/Ucv8UfNI0kE=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgCnB4WzfhdrgbdVKg--.34383S9;
	Tue, 08 Dec 2026 11:51:20 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 07/13] PCI: Move pci_resource_name() declaration to linux/pci.h
Date: Tue,  8 Dec 2026 11:50:48 +0800
Message-ID: <20261208035054.2801415-8-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208035054.2801415-1-hsyysy@163.com>
References: <20261208035054.2801415-1-hsyysy@163.com>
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
X-CM-TRANSID:PygvCgCnB4WzfhdrgbdVKg--.34383S9
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFW7Ww18KrWUWFWUZr1UKFg_yoW8GFy8pF
	Z3AF18Cr4rWFyjqrs8Zw4UCF43Za929a4jkrW7GwnIv3ZFva4xt3WFgF15Zw13Jrs2gF4a
	qr1qkryUWF4UJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlfO7UUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RhuomsXfrjNQwAA3N

pci_resource_name() is implemented in drivers/pci/pci.c and is useful
outside drivers/pci, for example in arch diagnostics.  Move its
declaration to the public PCI header.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/pci/pci.h   | 1 -
 include/linux/pci.h | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c..b336eb06f 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -547,7 +547,6 @@ void pci_walk_bus_locked(struct pci_bus *top,
 			 int (*cb)(struct pci_dev *, void *),
 			 void *userdata);
 
-const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
 bool pci_resource_is_optional(const struct pci_dev *dev, int resno);
 static inline bool pci_resource_is_bridge_win(int resno)
 {
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4ba2df86a..09546ac36 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -2366,6 +2366,8 @@ int pci_iobar_pfn(struct pci_dev *pdev, int bar, struct vm_area_struct *vma);
 	(pci_resource_end((dev), (bar)) ? 				\
 	 resource_size(pci_resource_n((dev), (bar))) : 0)
 
+const char *pci_resource_name(struct pci_dev *dev, unsigned int i);
+
 #define __pci_dev_for_each_res0(dev, res, ...)				  \
 	for (unsigned int __b = 0;					  \
 	     __b < PCI_NUM_RESOURCES && (res = pci_resource_n(dev, __b)); \
-- 
2.56.1

