Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425354;
	b=qquavrG6bjXZNe/cryRUpqK27d9EJR8w4h4oskpfVyXlpuURLq00p4sFD/kzv9y6zMHy
	 j5He2lpiawHHQIj9OPoorBEiwUgksmXL++jgeXzkBrf7LV534WoGF0i0GZ9H7W/T7YYQt
	 hGVGVCwp9klnN4eoQ5RC1k0zhettSsPnKsq/T8tfhAjBTISTBQZDEKO8TmjG/7thbenrm
	 jytsKKWtbQQr94IAaJn/Hq3f0B3X6hPLruMUgwNr5p5qZwqE2ZouNrqg6wF54aTEVOqZu
	 ZGiKN9rWJffC8504TS9JWdqR9DFPN5T+MxYd6AOMFKA4GAt/1IUExQ5r6SMcMCyOrJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hmUS0/oXtwz9fEpIGvqUmN0uvQ0VCSo0t3APWNiZ55c=;
	b=M1QDpLFgNUcUS7L7ajYQKa+jTQ1mpYku8B9M4whGZGG9jbJfcHHye55la1ojw7S1vS4t
	 JSLobD/f9iwzRcRM2RfEql0MchMqiBZWZ/6at6iQkXHSKAvHfjHSXl1RX6rcrBtaAna8y
	 tfJX2DN6DSY4biJt3Bf+CCFDMf4CmswdBLgYkmWGBLrt1bWLxs5Al4MBftJllGohBUX0d
	 4FZfr+crLQ0yPeMwaU6Gr6nRGExh5RbaejUb5tTMzTGrv/OX2djW8fZe3jcwhlMo93N3w
	 YYGdoEGrAHE2F/QNiM+qA/twqBk2wks2AVs/sh/GLYNyR+IoLZ7TWqV9oLlzPOshUCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giM2aYqv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64719606A320;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giM2aYqv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425354;
	b=hp1luJpbdCisiO49FJp4xCmnGuMP6/b2Ri4V/kmiZZyh5QDFBj9Vpo4vEG1a5C41eZfs
	 ZRYOkqW7fBPBgmKUlVkjzH73xxFAiy4RB6PGTXwx/whsKi38T+x7Nx1O+CMrAwysvGf+1
	 z5rnHK2NZm7xqaKMS4BYUOsojcyUlbrkJQevcdrfzJmiZuw0ZmQPK5nWl0TN5SCKfx1Vz
	 1huhlnqz5QVodu3BsoHby3ECJNIZo67DleyhiNEWfuBvNuVb5b8HPltRcQk7kXM4w34wd
	 tAjJmasbRh7TDb1EExdpUeXC0+ovTfZdMHN1agcMf7XLU1hLvOs15rUc/wY1/vwchTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hmUS0/oXtwz9fEpIGvqUmN0uvQ0VCSo0t3APWNiZ55c=;
	b=IA1baofhN5MT3iPwzOD9A4uK/UuRRcfePhkVfiXj0taV4STtk93WDAMMJiNQPii+LUgc
	 +p7WGQ3r8MMtUHIk233F491eHr0ZQ1S5+Xp6Lzt2GKQcjS9EzXRMS+mftyHPBXD/yrydt
	 3I/TUeR6ZkZIbl6SY48J//EmJBz9LVr0o5g71j9N0kn74UgB1JcS805JMcGWfEiirJlOH
	 MFu2lgZf4ulGmpsuu2hidrpr1OtZosmU00m37m6+Xu0ipgCLNyEQgcFmbS+rd6aQUJMrS
	 9WgwkKRwwIrWkLopox4GKw0A1bWvApogPmRM2YrZ4rcbvPYZHMAPEzimLqo0Pvulaiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4E521F01562;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425354;
	bh=hmUS0/oXtwz9fEpIGvqUmN0uvQ0VCSo0t3APWNiZ55c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=giM2aYqv67tvHXLNhcjvvzg1fOsFiNj5sU8xO3qDZr8Bf4MIrA1Lya2hBaZqIrKrs
	 JjWj9kuBYET6Bur3pbtgaktiWkmQN1v5/UbRfprO/QvMf30SBuIj58bEPzcF4fb373
	 m/SDvjbdd+e0nGsoSrF0U+MW8OBz1oXRyo4esvWYVpxn4zhUm/+tg/+Zef5P/WTrGL
	 afBqIyi86mk6HUY8GIMHIqgR5PVXcke22V3rRQffSpuy3CTh0fwP3Nbx8jjfpfoZtG
	 ZBtznTTGXs7ozXZD+ZC6o3TSBEjEz2p0IR+uQelUwh3amVthZ97GYJNAxmkxXpzXeF
	 ZvzGuc2cjsMGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DBD5546A1;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:34 +0800
Subject: [PATCH 01/12] dt-bindings: soc: sophgo: Add the dual-socket SG2042
 and the Pisces board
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
Message-Id: <20261216-sg2042-pisces-v1-1-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=1060;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=EuGOC0Icmd+EP6HrHvzxGiMSIFrL86V57k2XgKmFIMg=;
 b=0uWYVs7L+zzK1FNxUP1jA4RUt8aLQL7yjVKI/AHbKb5gtLiS8yuojMZkQuneCBOMvMfPJX0+M
 SUPQzcF6nj3A2fHHc9Ey9g//6Go/GL7R2axwuV6xeYSlA0LcUiH4y62
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add sophgo,sg2042-dual for systems with two SG2042 sockets. Pisces is
a dual-socket SG2042 board from Sophgo.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
index 99194d8721efd9753506137812eb51f2aaffc3dd..9c6bc4b1d2f366222fedeeec4fcc367fa1e017d8 100644
--- a/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
+++ b/Documentation/devicetree/bindings/soc/sophgo/sophgo.yaml
@@ -50,6 +50,12 @@ properties:
               - sophgo,sg2042-evb-v1
               - sophgo,sg2042-evb-v2
           - const: sophgo,sg2042
+      - description: Boards with two SG2042 sockets
+        items:
+          - enum:
+              - sophgo,sg2042-pisces
+          - const: sophgo,sg2042-dual
+          - const: sophgo,sg2042
       - items:
           - enum:
               - sophgo,srd3-10

-- 
2.47.3


