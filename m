Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926975;
	b=G93UCnrb2BYCi9bhkE07TMmZCNoTqdx3Xk/dtUhyiIV22dR7Wk/BJgGLti4D7+3SOJfn
	 syxYb2gDsCKbfCPA/k9W9XiOp5OJlQOhXG7qeU8TBodFxtMDqO87jP1uWhu8H+OGszRSa
	 Ymqk4Y6l1OheYRXM5GfxBT0zZRfgXcjOp/bukzRpMMKgWT5FOOtxcQfIbKQTvctpjH3k7
	 xw4h1j/tRHm9TMXRI1tYS4rh6WDG5veqAO+5AWKJdonuHaavplGEsnR18On7b22G5T1/I
	 VMMxzLUC6qr1vZgrTQ5XFuXHcuYi+ywpYAW2rzZ/NriEu46F+ArL4/fMnnfhIJXfQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926975;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=nt6lmE2uJ7AqMUeb0xkMwoYN3XBg4bLzanaE3muU24U=;
	b=qppNuVrH4sZFf2vPfvOePSFun3KUDPJo7TG5pJP9QIHXOLQ9beUO/4Bb6mJx1nF7zdMf
	 SO0Wa4d6YLXOfFC3TN4/wGKuuw9dDWE+a7DqlxnlDTTK5c8ARP1P+0McfEcAVjofWrKZf
	 crFSylbHi4AsTz7Y913bM7l0b7MzoQDLvrQMepvI+VkkTn50ujNu4713pTFHtbNY2UdBl
	 /jprrhlqKOwdc2ijrRdWKIpAkPoEeumKuYHb07ND4pOHQVlwilSJb5jvcZXI3/3kxHMrF
	 wCu/QR/oqcv+cpC7vPc58L7E5qbgN95V68gg71n6UmNSNccPBCckAoy8J50e0aIoMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cknow-tech.com;
	spf=pass smtp.mailfrom=cknow-tech.com;
	dkim=pass header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=SQTSQhxM;
	arc=none smtp.remote-ip=91.218.175.174
Received: from mta0.migadu.com (out-174.mta0.migadu.com [91.218.175.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E52606A31D
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 18:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cknow-tech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cknow-tech.com header.i=@cknow-tech.com header.a=rsa-sha256 header.s=key1 header.b=SQTSQhxM
X-Envelope-To: linux-pci@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Xnc/qzTv0FUIl1Rjj8fR7Cbwjekf7z9Zw6f6XhocXXY=;
 c=simple/simple; d=cknow-tech.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796926971; v=1; x=1797531771;
 b=SQTSQhxMpg1pmDrR6aLlYL6gjMh/cCSVXav4taRJDaHAykSD5ckoh0YVMCHeZASDuSGXhLOn
 c7w27qq078w641El8K4Vxf81EoXUG76wf1xUZyFP5pvXfLDq4wX+9OKnJhP6FdLRd3n22rasnrU
 A/iRm4I3SL1snw3HO3IaYnYQaA82wL/qiWhUO4Rhn9RqC1GdbT3UJYBU9rVxeF0VTACgvXJpEap
 Ec5yHJ397k5hI3qaxMGEXN3jA7InsR4YhJqAycYobilF8dRCGA1osWJUywaZsph9PNi4Ej/ybds
 ueJLW1wz0ckBnsDh2lMtZFOl2kqqlcY6XFZI2GX/sbmRg==
X-Envelope-To: linux-pci@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c5b81b1aad5b4a1;
	Thu, 10 Dec 2026 18:22:51 +0000
X-Mizu-Trace-ID: 9c5b81b1aad5b4a1
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:22:46 +0100
Message-Id: <DNH9G4DEJ9D5.1N15URF1YZ6XP@cknow-tech.com>
Cc: "Lorenzo Pieralisi" <lpieralisi@kernel.org>,
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Rob Herring" <robh@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Wilfred Mallawa" <wilfred.mallawa@wdc.com>, "Sebastian Reichel"
 <sebastian.reichel@collabora.com>, "Shawn Lin" <shawn.lin@rock-chips.com>,
 "James Le Cuirot" <chewi@gentoo.org>, <stable@vger.kernel.org>, "Manivannan
 Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>,
 <linux-pci@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>
Subject: Re: [PATCH] PCI: dw-rockchip: Clear stale link down interrupt
 before unmasking it
From: "Diederik de Haas" <diederik@cknow-tech.com>
To: "Niklas Cassel" <cassel@kernel.org>, "Bjorn Helgaas"
 <helgaas@kernel.org>
X-Mailer: aerc 0.22.1-1-g4d019fac5ade
References: <20261123121217.1107902-2-cassel@kernel.org>
 <20261209172221.GA1661827@bhelgaas> <axq-Bmjwd61Qsbfw@ryzen>
In-Reply-To: <axq-Bmjwd61Qsbfw@ryzen>

On Thu Dec 10, 2026 at 3:58 PM CET, Niklas Cassel wrote:
> On Wed, Dec 09, 2026 at 11:22:21AM -0600, Bjorn Helgaas wrote:
>> On Mon, Nov 23, 2026 at 01:12:17PM +0100, Niklas Cassel wrote:
>
> (snip)
>
>> Applied to pci/for-linus for v7.4, thank you!
>>=20
>> b376b3ff9cb0 appeared in v7.3-rc1 on August 30.  I guess there's not
>> much testing of this platform.
>
> The problem was reported:
> https://lore.kernel.org/linux-pci/08cc96c5171fc969b074371692e6d95d46eba60=
b.camel@gentoo.org/
>
> on a Quartz64 Model B, which uses the RK3566 SoC with a PCIe 2.0 x1 PHY.
>
> This is different from e.g. the popular ROCK 5B board which uses the
> RK3588 SoC with a PCIe 3.0 x4 PHY.
>
> For some reason, the problem was only seen on the Quartz64 Model B.

FWIW, I have a NanoPi-R5S which uses a RK3568 SoC and I have not seen
any problems with my NVMe drive. Could be related to RK3566 vs RK3568,
but maybe it's also board related as the Q64-B's PCIe connector is placed,
let's call it 'unusual' (any device would stick outside of the board).

Cheers,
  Diederik
