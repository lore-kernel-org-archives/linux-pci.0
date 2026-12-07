Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644567;
	b=Kx2KCtl9Cz9zG5Xh7kRF7nbulywCYZ8DdoeqvpnVF8U/0EcRpuVdr+hAYPGPVKXc428c
	 dHUmTxLJJW+lrPkK5kTAm+63oHhZgo9DcLw91Yi6CKVYohXtEuJ5glOiYGrNJPCifmpyJ
	 bId+wgOzksTn8jp7BvIyRev6/fuyObgUZBJsv2QmmBWtdtXrVxbbLn/ML0eUsVTOiq/rU
	 lMWg+tFX/6bqw89ftrg966mL/wd+NDD9WWkvOf1+58dYCL/w8MRR6LsMdIOKpa725ay4p
	 7y4Fnw09Q7H1F6nmqyHMx4S30Ye0u4qW+Z4k0SmepPivwzt5acr58oWXn5nmkOmoa2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644567;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=DO7zay5UIQMZPCaaIJ9ht8QCtLqjEu19To/UbTdD2pE=;
	b=d3+VEfuJ/gTIhnXlsIy9yeWRVILbXQTzgHUTawu9HeH1peXfMnPZzGAT/4uYyQ5Mm1Ir
	 o/u9azUXpF/ZIdOd3Q4AYvG5VON2lb8BYpoVomhDgbOQFd8uFInMSXK8yvv0EE/kLop88
	 CtLKkl8hK4xYrTuGiVrpsd1qmTJ/PFScKcVOEaxuyLZId+kWqPd4qz7yS6a6j/obuoW81
	 Z64ebcKlzYJdUkz5UTt4EC/9N92CLgPnAnRxiiPixcW8SN/vf1WtvIXV4zNhCP1pMmnLs
	 mrL2AjxxIY0bZ+AgWk49qkyKsQrttbtdIO7LQIbjHSZUT2HsML+eMnURsQlsRmCXeWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ok6tMI3G;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D464606A6BC;
	Mon,  7 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D464606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ok6tMI3G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=DO
	7zay5UIQMZPCaaIJ9ht8QCtLqjEu19To/UbTdD2pE=; b=Ok6tMI3Gracqf6qdXv
	ZtNcs38EkhiVxjr8trDKUXWKgxoDW4mlNPWL/kcO36Uhp5rgVUQAlGk6ri3UdtNb
	AlQH+5eXiMcHFMYkcqVGc8uELgeGyowFq6UWIH0xYaKeCGMj2LuYaqRn1qw7Bw2R
	dXrENiDxaByqt2LdECsQHp4mk=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S4;
	Mon, 07 Dec 2026 19:55:24 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/8] PCI: Add pcibios_alloc_resource() hook
Date: Mon,  7 Dec 2026 19:54:58 +0800
Message-ID: <20261207115504.1682865-3-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115504.1682865-1-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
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
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxWFyfKF13Wr4UtF15WF45ZFb_yoW5Xr43pa
	yxCw45CFWrWF13WanIyw4DAFs3u3Wv9rW3KFW3t3s3Aay7Ja4DtFy5JFyUWrWUGr4DKF17
	tFn0yr1UCFWDJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUYFAUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7gwzZ2sWnqzLIgAA3Q

pci_bus_alloc_from_region() currently calls allocate_resource()
directly.  Add a weak pcibios_alloc_resource() so architectures can
adjust which ranges are tried, e.g., to skip an aperture that must not
be assigned to a device.

The default implementation simply calls allocate_resource(), so behavior
is unchanged for architectures that do not override it.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/pci/bus.c   | 13 +++++++++++--
 include/linux/pci.h | 11 +++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index b489aeca2..6879c39b6 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -194,6 +194,15 @@ static void pci_clip_resource_to_region(struct pci_bus *bus,
 	}
 }
 
+int __weak pcibios_alloc_resource(struct resource *root, struct resource *res,
+				  resource_size_t size, resource_size_t min,
+				  resource_size_t max, resource_size_t align,
+				  resource_alignf alignf, void *alignf_data)
+{
+	return allocate_resource(root, res, size, min, max, align, alignf,
+				 alignf_data);
+}
+
 static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
 		resource_size_t size, resource_size_t align,
 		resource_size_t min, unsigned long type_mask,
@@ -247,8 +256,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
 			continue;
 
 		/* Ok, try it out.. */
-		ret = allocate_resource(r, res, size, min_used, max,
-					align, alignf, alignf_data);
+		ret = pcibios_alloc_resource(r, res, size, min_used, max,
+					     align, alignf, alignf_data);
 		if (ret == 0)
 			return 0;
 	}
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 4c1b1e557..e726730c1 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1223,6 +1223,17 @@ int __must_check pcibios_enable_device(struct pci_dev *, int mask);
 /* Architecture-specific versions may override this (weak) */
 char *pcibios_setup(char *str);
 
+/*
+ * Architecture-specific versions may override this (weak).  Allocate
+ * @size bytes for @res from @root within [@min, @max], using @align and
+ * @alignf.  An architecture may split the search to skip ranges that
+ * must not be assigned to devices.
+ */
+int pcibios_alloc_resource(struct resource *root, struct resource *res,
+			   resource_size_t size, resource_size_t min,
+			   resource_size_t max, resource_size_t align,
+			   resource_alignf alignf, void *alignf_data);
+
 /* Used only when drivers/pci/setup.c is used */
 resource_size_t pcibios_align_resource(void *data, const struct resource *res,
 				       const struct resource *empty_res,
-- 
2.56.1

