Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511799;
	b=IFFuOzNmZRTU0WE5g3d4+aN7U8J9Nk95F0BMcPOakJI6LT4uCuf1ESWOHsvCX7ta+FIp
	 ShmERkZqSB7i/BX4VWPRrI/5R7ul5FoIVaee4wK7qjtqM6MdVOgUmp1t8hFeMEz3PV+3B
	 bqYDsUevT+wj4/RBzpHwphhWMWb9bjigd7oeuURRBDr+vFtXyPAg0bCmEfpsqOiYZqZYy
	 WCBdLqpqkYhuhHtLjLVH4TgGbb5ZqfOmp4iGB+S9VtSmZZsj3sdo/37Noc0MXhf70ehsA
	 nv7h7qqTcmt1kUR9N9diC7BcaGeomktb1bV2p71q6yQ6yy1ajg0xL+J/qpZcsRjfvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hu3DzUxBM8DdEw0xGZ/XdBgbrzzUD1hYuyaFgimV2cc=;
	b=kReMbEpqF3HmpzYlehenaG/cgHv+McTHbdWvi1mVkw13rkBx0LDEErgVF/G7+K7Fjfig
	 AQmdEiiVyjluvGm9O9ukJaLaD4i+WgHSMUmrSmgb3XF/a2bG8RaFHigJyeCU6P2B1XO5h
	 AO8JhOKtVn/rIVYWlGkrgwEOTuYOwWKZ0x6gnRXjF2Ga05MdQUE9BHRUo+t0FCPRxIa7e
	 zDdjbVfLrwxlA7d3c3yaymkWiDnZ9RJnkEi5c3Hc7Qv/Ax5D9arCo/1ywZ9JZ0UjHvOwJ
	 au9jB0WuOA97Slb68G+MhPFSZ+vLBLZPWrq6LyhZb8xy61hkuQdpV5kDKKOpxflKfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyY0Mq67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FFF606A688
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 12:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyY0Mq67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68BD31F0156D;
	Thu, 17 Dec 2026 12:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511799;
	bh=Hu3DzUxBM8DdEw0xGZ/XdBgbrzzUD1hYuyaFgimV2cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iyY0Mq67ORYZj0IWYZSBJt7/fZhr2NBi8BH4mgX6v/EofhuCfMOQTNf+MPjaYZOq1
	 uQpNQB2oyL1JX2wiFJ20d1y1ov3LQK3L2rhZbRHKuKsLU2Cx2RWHDV4fGYU+iTg+tv
	 5/QJiLSKxmpgBoTK1fkYGPCfNo0n2VbIfnjNB8ntwbIjGJTirVvk6fzikItPqjFwr3
	 6pWpPMg37vd6VilH/dL9psw2DY+Yqrford0YG4bAwkTPVxes74bXAAFRnf0l9wghHN
	 y98r1wVYMKOibowIGWR2rSHMtOhW3l1cPiWMBS0c7k0Y3N6x/Ye+xbmK8hX2367vn/
	 BDD/OJYc0hmBw==
Message-ID: <sashiko-outbox-275266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] riscv: sophgo: Add the dual-socket SG2042 and the
 Pisces board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
References: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:49:59 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 2, 6, and 8: no issues found.
- Patch 3 ("clocksource/drivers/sg2042: Add the SG2042 shared ti..."): 4
  potential issues (2 High, 2 Medium)
- Patch 4 ("clk: sophgo: sg2042: Watch the input divider for rat..."): 1
  potential issue (1 Low)
- Patch 5 ("clk: sophgo: sg2042: Keep registered clocks local to..."): 1
  potential issue (1 Low)
- Patch 7 ("clk: sophgo: sg2042: Prefix the clock names of the s..."): 1
  potential issue (1 Low)
- Patch 9 ("dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id"): 1
  potential issue (1 Low)
- Patch 10 ("riscv: dts: sophgo: Add the dual-socket SG2042"): 1
  potential issue (1 High)
- Patch 11 ("riscv: dts: sophgo: Add the Sophgo SG2042 Pisces board"): 1
  potential issue (1 Medium)
- Patch 12: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 3-5, 7,
and 9-11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sg2042-pis=
ces-v1-0-f0466c2bda53@iscas.ac.cn
