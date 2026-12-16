Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797425354;
	b=nM/opSTvHD1dI44tsOuLEM2JkU9Lbb7A0nZTPm8x7MlkylH6JBNAcW9GmKQaD9qANbXA
	 4vhREph8w6edd6Hyq6IvZHlLfMApnph5CrAbDkHXCV0RG7dSVa6D+D1AA7BsAV6g8q+ho
	 nS0JhNX8UULxFs+TOZruocutkU2NdE0uwjRt7aFaNi75c6ab/b+UIusbVi6Hj97Ci1N66
	 VrYfOVhA1KI5354U5DNp0dpO5KUglNRX+6wCGe1DepbIKm7d+Z2DTBwV/Ovbht1JUwpO+
	 qPufF06F4IFcRccXiYkscevXlXLss6uXs7PaoEVONHs32ust1mb+BQtOeuN12MQhU7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425354;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dnNkQVTsn61yIddg2c4O4wY8CmyiK7rQrMTm0wYrKik=;
	b=FZaK45UvMZ/P+AfXy8r96R8GZX/9ubZJ1g3UjvLB/V3myJt3fOAhpvZPn4E9jO++3iax
	 /OTYsMY1M1nXvpeedNPdIiqOl3XGShQBIzeM4SC7iARGLgWnc+UKgzTUPTy/k/GmWxRPP
	 OEYFU14I9Jyo4h8oUMGM1LuhJw1yX3m/8jHcFYIaC0P9cd9up8DP+Sxp6i0IhKPnfHhCe
	 6XZmJZKUcGJU88M5FgbmywnTJgVhD2d1GOP4aQo7yyP0iHDrk1D6gRD3QpsNBA3n805CP
	 uhBGtLEV6GP5ocW5mQKLyC6OedbAvw1dG7y3vrBrkSd9JriMdxujJcYUrNhqz8oFw5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0n1KsGX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557A3606A31D;
	Wed, 16 Dec 2026 12:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0n1KsGX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797425353;
	b=3GdYdjaCyd3ZT5wY0NdYooJavUcg/2j/ksT7/GCc26aOGuHpKLpQ/jP7Q5K4YYAj1gjZ
	 8Ra8ZLSHMO8swsxxiAchapQlF9dCh09p0yFLOdTCXYRD3kBjyKSSfr+h0/UxwnIGWHZn+
	 +X/MdxVuZABOeMqEbCm6eSRPTlHns+ZAPRqt3fxIzFCSaGRlRgS+Q6IONUWWOttuMEmAp
	 rohxyoCchKrW/OYrMXet3ox3oQ5b/MzKBjByKe+/sG9u5A+EqlFuHDejxBp6fm2eDJrYp
	 SI2oIz2q/XjXzsJcJj/HPt8lyQL+nDusVX5P9hG04KtUW0sBeMdxbtXINV9RurU6L9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425353;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dnNkQVTsn61yIddg2c4O4wY8CmyiK7rQrMTm0wYrKik=;
	b=YyS/ULqboxLles4jl0MYZ8W803eZ7HQVMSNNhafC/P1UJLI62Zh4Rr/Czf2HvC5/kldn
	 /GbslBdNPt9o/KQmhQOFLhOm0dK4YnrKHQifsv7u6RraMhZMAXpEo+Ug15U8ZvL18p/VW
	 5cxGUFVkoTNALlMd1geM4qYjFtsm/TlR/89Vc8/VkiXoJzqxWpPvHYgJ1itWl8+1O5bLT
	 FVSZsjN3Ps4DpMQ7dz2lOE5Au1pAy7wgY7mqILPRCRtcGRTP8HhdZsTuE+snoCutbm0n7
	 /mr7RRw8EspCLfKY/Z+J79ml1DDBw8hnpd97/XJmzNJN7rbeETXqB5sifNEj/k8wErw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 464721F00936;
	Wed, 16 Dec 2026 12:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425353;
	bh=dnNkQVTsn61yIddg2c4O4wY8CmyiK7rQrMTm0wYrKik=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=c0n1KsGXEn86c416ffyOYBucPaiqgCov55tRr+tZFGMvMIKEqx1/iLjAwlQsbasy6
	 lOdLNGRgp8o+HDiRPulKgC8lmD+pEvU+jUDPg6jSse9CIf/PNFUW+F9nKDVALW6U0J
	 wQ39JKj7td8hc/KVHCw02zhIit/9NKicuXZESiFQIgo5aGJq4mH+0My4IgjOONoV+Z
	 zdrcNmrwIhyaZBIPzFCEaP93ImT86g9zIwIs7OqHfYvgJA6HTAC6ZBPNx00yG6zuNl
	 BmPEyLURE9Bdbdp/8jpvsrZ5jMsBI0HqGWAHu5zsblav6ORObZm9wkb73QHUxrYbTu
	 gUsZzuaevH7fA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9617D546A9;
	Wed, 16 Dec 2026 12:49:12 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH 00/12] riscv: sophgo: Add the dual-socket SG2042 and the
 Pisces board
Date: Wed, 16 Dec 2026 20:45:33 +0800
Message-Id: <20261216-sg2042-pisces-v1-0-f0466c2bda53@iscas.ac.cn>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO2HImsC/x3MMQqAMAxA0auUzAbaUEW8iji0NdUsKg2IIL27x
 fEN/7+gXIQVJvNC4VtUzqPBdQbSHo6NUdZmIEuDIzegbmQ94SWaWDEmojz2IUby0JqrcJbn/81
 LrR/80ml5XwAAAA==
X-Change-ID: 20261216-sg2042-pisces-bc22f85abb24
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797425350; l=2579;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=vyfdk7wlN4SsP/vMCqurUzdBr5TaKoVB49kDWb3/FmA=;
 b=jUk1eZAQjX7uN3Xwos17UwzeQ3d5gYQK6alEst//IBKHE/Dnivhd61pH3KTuzA0kV7GgGX0Sq
 zX9V5/eqFKkAizyyQgzfTurIjdHqk4QWxt5qBX57Zax7f99QQ4mIbTn
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

Sophgo Pisces has two SG2042 sockets. This series adds a description of
the dual-socket SG2042 and of the board.

Each socket has its own clock controllers and its own ACLINT MTIMER.
The clock drivers register the clocks of each controller separately and
prefix the clock names of the second socket. A DesignWare APB timer
that both sockets read at the same address provides the clocksource
and sched_clock.

Patch 4 fixes the mux handling of the existing clock driver and can
be applied on its own.

Tested on Sophgo SG2042 Pisces and Milk-V Pioneer.

---
Han Gao (12):
      dt-bindings: soc: sophgo: Add the dual-socket SG2042 and the Pisces board
      dt-bindings: timer: snps,dw-apb-timer: Add the Sophgo SG2042 timer
      clocksource/drivers/sg2042: Add the SG2042 shared timer driver
      clk: sophgo: sg2042: Watch the input divider for rate changes
      clk: sophgo: sg2042: Keep registered clocks local to each controller
      clk: sophgo: sg2042: Use a register lock for each controller
      clk: sophgo: sg2042: Prefix the clock names of the second socket
      clk: sophgo: sg2042: Keep the APB timer clocks enabled
      dt-bindings: PCI: sophgo,sg2042: Allow numa-node-id
      riscv: dts: sophgo: Add the dual-socket SG2042
      riscv: dts: sophgo: Add the Sophgo SG2042 Pisces board
      MAINTAINERS: Add the SG2042 shared timer to the Sophgo entry

 .../bindings/pci/sophgo,sg2042-pcie-host.yaml      |    4 +
 .../devicetree/bindings/soc/sophgo/sophgo.yaml     |    6 +
 .../bindings/timer/snps,dw-apb-timer.yaml          |   20 +-
 MAINTAINERS                                        |    1 +
 arch/riscv/boot/dts/sophgo/Makefile                |    1 +
 arch/riscv/boot/dts/sophgo/sg2042-dual-cpus.dtsi   | 4836 ++++++++++++++++++++
 arch/riscv/boot/dts/sophgo/sg2042-dual.dtsi        |  871 ++++
 .../riscv/boot/dts/sophgo/sg2042-sophgo-pisces.dts |  263 ++
 drivers/clk/sophgo/clk-sg2042-clkgen.c             |  252 +-
 drivers/clk/sophgo/clk-sg2042-pll.c                |   34 +-
 drivers/clk/sophgo/clk-sg2042-rpgate.c             |   12 +-
 drivers/clk/sophgo/clk-sg2042.h                    |   29 +-
 drivers/clocksource/Kconfig                        |   12 +
 drivers/clocksource/Makefile                       |    1 +
 drivers/clocksource/timer-sg2042.c                 |   93 +
 15 files changed, 6289 insertions(+), 146 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-sg2042-pisces-bc22f85abb24

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


