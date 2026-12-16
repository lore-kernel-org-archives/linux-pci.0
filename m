Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425354;
	b=Pld5oURMm4XGoe603IjfZmcoSB3NJB449ZqdYNa73vD9z4+ibHFc9lUrmwGQYmpFdJXX
	 rEwHrVyND/j5EUhDvZhXI5LWbVMDoItWj01DLAPwGhfVm4iX1ckwvAeIK/0hhh6SvovaO
	 tnJAlezK30X/qvWD6TR9qfR8upj/pxfRJhY2AXXiMh3loZCect1+fDO0f7OYG7qyfNTBN
	 l0PoI4nm4BZ8dvxOGDVTb1wNUJVzw0AkFRlMFL+IBMlepjIILobAW/DCqu1WWcRjbgitO
	 bA5HEBmEcTlmKdCgc9lST7OILwRbdDyMzrsEjKQ6bxw3wb7OLtGmDIAeGt3dbmzpVwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+f57lmT3x/6YveK84Z5p/T+qBYyKKdweFOWMkSG8Gtc=;
	b=RRtQNsDJZqOftJetCh/v5cqA+FCp0MtN7vCvB2QSJL4VTVdJuxchf3xFA4eV0L5qys3q
	 pAKv2J5PjQlizvYCVcL1Xgjzqjai4LLvRXIuN2Ifi+L2ZTx5NpYvJx4rb6kAjgULuRq/e
	 FTcX68ED6fwKdSLNLjT5Ou/ndHrj2ll/hGQ7aeoKmIfX8//+APSGlMYP5Cajj2YzpxgJc
	 6JY8qd97/Cm1RQcvygyf4cLOIWVsnaBwN+FUU3nEsfq+ZmWqJwcZJIdTaiSs0wm7VQee2
	 YvCVFM3l/SQb+eMGw2PCRA2nMBKXjjOMvHpNFQznwX1qrMi0qKaydTM7zQO4tc3n0QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpE1BYCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BE3606A333;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpE1BYCq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425354;
	b=vpnVU8F9ERXgiJQwtXv8O7TCavACRDBNii2clKmTWdQuqyIQYbEST1N2/vV0tRAhhXnA
	 97BUr4Xgj+cPnCh1aMcJDQn9MS+Dt0p5SSJppYdtoBHZ2JfDMzVMLVHvZW/nEAA7dKCF0
	 CyAfxqP6mPGW7ca6PNYWrwxmpm8EtVX0iHc67NV8wZ1MDjIm9PjoS3KVQEhfq7bFAnV0M
	 UPDwJQhPNCvAX8dh0KoLPbHwVeGaepkiPxVZqrBOcJrUY2DW6V6Fxo4fl+tN5ZuYYuUnm
	 nmpmVkLcNd/VOwBISm2RCz0JwfBZGZuNvvGvjjjMu0qX5ACgrwTy7Bk4JRi2k3QC7Zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+f57lmT3x/6YveK84Z5p/T+qBYyKKdweFOWMkSG8Gtc=;
	b=vGlTGy+JpLJURluRVJpY8r3X/0RYznaVrrVukPUZg8SVk8xlU2s5XD5BbcWor/HWpVWl
	 12+nefhAbLgBBfWYswuwYkAdlfnwIia0Hj8YMqHTdtjlRDS5OPlrE4YuBTn3H/XsY1lEY
	 NYYRIkCoXPfFjM8KPxdUjcnfDX8SLxqWUmPeB7rFifnPpAYoMcDMJ+LRWDqjcBCIyHLxw
	 oECxQm4FSSP7Z42NZwPHfPGGsBik76hEcx+z8y2LAJHLfzye9Iy55mXgfqkJXxMTMq++9
	 Qdedimwcb1TGZ01eXbF4WOYM0XJV7C67XEuMgBUaQXpGUJ2N2p/u6fDeHA75IztT2bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0D6B1F01565;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425354;
	bh=+f57lmT3x/6YveK84Z5p/T+qBYyKKdweFOWMkSG8Gtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZpE1BYCqwkykPBo+HnOshOLdoouZ3pj+reeXWclG7cLHufDiB60n6g1FkX3ivANrK
	 GrVIu5Ajh4hVRH10jAe9DA1Cb0vCkmlQEnZZlGzwsS/XVEwFuAFRKi4eqEulEebnCn
	 JXOf4RVEcm7/E2Fmg0cfDQJqhCOpzTEYEX7A21BHi8MfHQrqDObWbf+Ex6KtvVEJyD
	 JGOWzpv0SqiJBhWBqHE9Gh8hXGJPy6vU37PUYNG2zr/n69c9peR0H0am1MwYeJVe0P
	 DOQ/eMJ+5GA9GeZCBkS7QAbzHBB459kosiPjYNQHAMEXu0u+/JMlodPzdeb94/uE3o
	 CQgxKeuWUe39w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69094546AD;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:35 +0800
Subject: [PATCH 02/12] dt-bindings: timer: snps,dw-apb-timer: Add the
 Sophgo SG2042 timer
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
Message-Id: <20261216-sg2042-pisces-v1-2-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Chao Wei <chao.wei@sophgo.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Richard Cochran <richardcochran@gmail.com>
Cc: Chen Wang <unicorn_wang@outlook.com>, devicetree@vger.kernel.org, 
 sophgo@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Icenowy Zheng <uwu@icenowy.me>, 
 Yao Zi <me@ziyao.cc>, Han Gao <rabenda.cn@gmail.com>, 
 netdev@vger.kernel.org, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=1622;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=LpOeI5PYsQndUAYHYOtm0HfrBCWG6lfE4O6EAdLUAyg=;
 b=AnIrP66CL1xCYVWx/gNi9GGmcIisLHHEO11W26+zo0MXDPgXlQUi65772EcJWEtFm4+KNg6x9
 v6bIZosg9b8CB7XPWtHPtLyJqoabM3XBnWEx2r+lDUjMs4RL5XRgeDR
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add a compatible for the SG2042 DesignWare APB timer that the harts of
both sockets of a dual-socket system read at the same address. It runs
as a free-running counter and needs both of its clocks.

The generic DW APB timer driver would claim a node with the
snps,dw-apb-timer fallback as a clock event device, so the compatible
has no fallback.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/timer/snps,dw-apb-timer.yaml | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml b/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
index d33c9205a9093c1da564d4d508f9ea7261486c52..baea8d63f8e0925217cabfbff8786734b7d6a479 100644
--- a/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
+++ b/Documentation/devicetree/bindings/timer/snps,dw-apb-timer.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: snps,dw-apb-timer
+      - enum:
+          - snps,dw-apb-timer
+          - sophgo,sg2042-timer
       - enum:
           - snps,dw-apb-timer-sp
           - snps,dw-apb-timer-osc
@@ -48,6 +50,22 @@ required:
   - reg
   - interrupts
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: sophgo,sg2042-timer
+    then:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+      required:
+        - clocks
+        - clock-names
+
 oneOf:
   - required:
       - clocks

-- 
2.47.3


