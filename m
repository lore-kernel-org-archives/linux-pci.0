Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098591;
	b=ACNbq32a6BUmeM/tP8m6oXRRTIlcNsb66fRZHXmKjKpMCA82NVuIT9iyAJ+8rQ50VQtP
	 3/8olpx9jVacj4dWyDRh7lJHGCSsaVqMAdSqviLn/Wc1neujzXnSllVNKJL06SAlqTx0B
	 YvPLdQ+fxbVPg1ebiQIWZ5sNybk3MHR4GTuZKOAbpq8ugKd+MojLxTw/jmau49hUU25ns
	 4fznoSGm92Rf+uH19GhTTSUmh1+p3s9KbUZZ8FcKZtbUdx5jmTgOiUhkFSSi9U1qvicnz
	 4L11sE8gsUq3QzbSy8YR+egQvzPG4NUH3ig7Jt09EFnCTDrtGmgtlMp7Oikov3oSONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098591;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=/nLEvASiPcmQl4r6aB64RsFTUkMe5gxM95ZUlp0yBtQ=;
	b=w1fzhcbnVYxlhDICneTixGcs0tmJ/3c+boB8ilV3mgYxp5GRiRnFqzQoSHofmwaMFFoH
	 zBO6WerLucZOjW6wPZaKM55gMw8pc8awHDvspP2lHXQiPpoibr1sU0eKy74NZ/iZEeX5o
	 V0a3chrmcEowgeW9UWgPUlfPCYGilHla8av7420JVARpC2lAekQwFLYJVNti+/7lTShfY
	 xNY6VKydrPIQj5P5bnPQTiiR0PZxEM9SQ7lDewdGsewU57QjCP573qV0oRHxNrd8IzvRb
	 ujiwK6jswq8X/BKq8p3PHPNWy8xXWFRz8ToUHaFOO7bi6Io8FUbbE2D+gvZmHIXho4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mJk1XoG9;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02637606A31A;
	Sat, 12 Dec 2026 18:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02637606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mJk1XoG9
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jmvS54r0szMlrP;
	Sat, 12 Dec 2026 19:03:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797098581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/nLEvASiPcmQl4r6aB64RsFTUkMe5gxM95ZUlp0yBtQ=;
	b=mJk1XoG9mw8X+IuHL16UaEGe4XAQiLX1zDzx74MVP0Wy8NGICxZhDlFBqPvJbQmsOt1m3v
	9En2nptqbDJRGG48vbKcmqOWARgACsDPspbtfWol3djybKzukUhRz8omrWhaD71MwzBvhC
	MKSXnY0tJOt5hhC5V+yVL/U+qhy7w7e3JFxbeJfwJ91v9Gqktj/qGp0ro8YXRDuyQZt4CW
	Aki371+4slqO0G8PAy8dzPXv9qk+Vx+5hcVbu2g78fnqkeghHO6njccYKmt2AbGio7kxY0
	VDT/9vzkCL+Yavzqu3r/IIzO5u54XJuKH6zFqqvOIAHcUwEqzZS5xC3sO9mKSg==
Message-ID: <dab257f7-8fb4-4803-b071-3f9749a51ab9@mailbox.org>
Date: Sat, 12 Dec 2026 19:02:59 +0100
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce
 IRQ with AER IRQ on R-Car Gen5
From: Marek Vasut <marek.vasut@mailbox.org>
To: Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Koichiro Den <den@valinux.co.jp>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, Rob Herring <robh@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
References: <20261026224447.606715-1-marek.vasut+renesas@mailbox.org>
 <179389345264.20463.1333025624372387908.b4-ty@b4>
 <2f165deb-eef3-41c0-8359-28f2bd24a37f@mailbox.org>
Content-Language: en-US
In-Reply-To: <2f165deb-eef3-41c0-8359-28f2bd24a37f@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 8ccc4773ac4f2005200
X-MBO-RS-META: kkpeayfymcgdqymmhfsno3onrw5tiqdu

On 11/5/26 5:38 PM, Marek Vasut wrote:

Hello one more time,

>> On Mon, 26 Oct 2026 23:44:18 +0100, Marek Vasut wrote:
>>> dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with AER IRQ 
>>> on R-Car Gen5
>>
>> Applied, thanks!
>>
>> [1/1] dt-bindings: PCI: rcar-gen4-pci-host: Replace sft_ce IRQ with 
>> AER IRQ on R-Car Gen5
>>        commit: d0373ae3a85d8bfe3f2e96f2d8acd2774b079660
> 
> Can you please make sure this lands in 7.4, so the bindings in 7.4 won't 
> be divergent ?

I am a bit worried this didn't make it into 7.4 . Is there still a 
chance to include it in 7.4 ?

Thank you for your help !

-- 
Best regards,
Marek Vasut
