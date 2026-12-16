Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425358;
	b=0rD9e2nj/uGlbuy/xaLlcib//JfYP5VUJr3MzDC8udVsxtocMEWBZCTVZy+tMzGHvcPN
	 tT4pJzUT8P8z9h8+bovHWifEuQ2HfEESVsmv+tK54SNuj5HhaQurkF1Dyi67ls5SVV/TU
	 hLeCi/AqJd/mcoS4DMGfdZn9ERkH/6JgaIfUWYkNulbg9rOZEl1KIRusGK5juu5/XUMRe
	 NAEwdXXZud+3fBVMmq6hRgYvNeaAxT1hFtDJWfqf1cDmIQUXNBGA7gK6ATGTIVtx4Kroa
	 PtZ4zJ9PlEWuzVxU7SOrl0/qNPdr4mOqkyxxlczeFfKVLGHlDx53/4XdZpEmafW6nNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rYwFt9zmwN5h4RcVxSlfsMfV4X1yOEUmLAgwc7ZNwNg=;
	b=3zx3JYMhE0k37+nN4dRlxVXTxIl7Qzg+IJgctSGBhDfq6bhhsOPU1VnjbAEGcyVoHhrp
	 IvPAzCNomOE0WWS/7gL7feVHg7xncWx4Ts+V7zBgQqCxHfD6D9d43/nDYzXQ4yCRjnaNb
	 mBQbGV3XuMHe6VPZvB8WG3nAPGvpJsZaDMuPdAS/IYg9dcGKs/WFjmbkiwOoVg2UCAqTV
	 1e5t11t8tUy6GSw0jSfe0LjdNKKoPVahQW0Chnbj3g98vvnTdwYIGOI1OyTlFZ5W26Agm
	 K2BCZshkr2aaRRIacZ9EWDtE8ZFxjDLD1NMEya2mH9lScdOR60hZUbtHW0HFFOwFblA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNApUHGH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD34D606A69B;
	Wed, 16 Dec 2026 12:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNApUHGH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425358;
	b=3R8pmTEsAib6GpdcHZ9qj1Bl0ojkqi10W6rLvZTFC7XmNBmXUgwfONy5Aoa5kRUohafM
	 Z1ICc0FTFFIrtFKdEf2oK5D/t/yhNIpTN4e7xmruVTula/VIZfAbN6YehaUd3bCmhNPE3
	 2Ni/vHavr1qpq0SqOWZZBAiXG81a8vLbwq5QzE3LuLmwLi34DVPesCI/oOiINZD5Dklbe
	 5RgMLtIx4bDNAoI3Fz00Lo8TKkIYc2Ub+i0BtrqjlGr0Hlde8D68EAHC0pJQEZO90/qhl
	 WV1tQLRlyzBGkhvAg2jUbkq0VUr0qv49qZBVVH1y8ylicOAXSSaa1uo2r1mWh2oPgfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rYwFt9zmwN5h4RcVxSlfsMfV4X1yOEUmLAgwc7ZNwNg=;
	b=0/imrZkYqLpixljX/J9EHL3ovJamw1QwJsHPnhpNoiXaqD3mxybg18n/NsDgV2fL/Eg5
	 L42bvdfU9StVMM46mCvSJEEQtUhisxgMNhqQebfyBR+Hei2g2r1DRKZ1dTkcmCMojz3ib
	 1KGMkYqZYTyrwfZ5elPnljUCyC73DU0JI49bbTm0LvdyYVWpMg5NkoauhkpMxHur5Fwmt
	 2v5cuFqhOJGEPyEfdvx22IU95umeZyjaBG5CizbDCOKq8XTue+8RwI0g/nprUYleHpEsC
	 4ay1CBOoSiIrWFUlCLhWtNUJp8LoZuH8zyIrhnENIf/MSnlc65J/n72qXvGFDYpqtUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 325C01F01571;
	Wed, 16 Dec 2026 12:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425358;
	bh=rYwFt9zmwN5h4RcVxSlfsMfV4X1yOEUmLAgwc7ZNwNg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RNApUHGHpnSt61SND1C+imV68EbkLpxqoWpr4deAbj0vih4zAXegVXwoh1u+Wcnx9
	 UUEszGy9vviVcECfU08zJHPXWtbkRYHo9q8Wvvx7ZR99BYVpZLzamrwZd0Lfr+V+Sq
	 PwhoWPPYVypfgJE3nh/x32XzHB9W/FZExyazum5CuMgzfqz92737jzNbKjHL+veKcN
	 bZACeawMDfFWR0LnV+Naucf3LfC6Wtv1RZtZobF0r93DVZ429NqwdU0d5pxYjPygsl
	 FZBufVFru8smYi9jyZnBzmpTwbvx+mVVimFOh7o7JgPahyRUI29twiBo0vc5mpgzyO
	 ue7VcEQ3/R/dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8F3F546D0;
	Wed, 16 Dec 2026 12:49:15 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Wed, 16 Dec 2026 20:45:45 +0800
Subject: [PATCH 12/12] MAINTAINERS: Add the SG2042 shared timer to the
 Sophgo entry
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
Message-Id: <20261216-sg2042-pisces-v1-12-f0466c2bda53@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=646;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=nalcHwY9OhkBqRVPn/GdACymWptr3z8Io+Q+pkYOMOY=;
 b=m1T6qlRrJ+uUJE/kfWLpeV4kIwOw9oRjFS0PNCva1lgTlboK6Pbe7Hg5FritFrlqSTWv4poPc
 R0reMJEPINtApgYlnc9C1CZGwjnjw6qOAm6lYOmNDnWY7CL132sPWLh
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The name of the SG2042 shared timer driver does not match the "sophgo"
pattern of the Sophgo entry. List the file explicitly.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c68108289c910b8ba1d336a1d8237a..7632606c449a037978909e986f490370960d0987 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26259,6 +26259,7 @@ L:	sophgo@lists.linux.dev
 W:	https://github.com/sophgo/linux/wiki
 T:	git https://github.com/sophgo/linux.git
 S:	Maintained
+F:	drivers/clocksource/timer-sg2042.c
 N:	sophgo
 K:	sophgo
 

-- 
2.47.3


