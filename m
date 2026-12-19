Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725465;
	b=3hipUCTCmXCmjXb4/ADtJnwJPzzqm1VDxK9Ox5o8CLlTV2uF9gZH/RrMiSxblxnV4WLf
	 GuRaTpz0a4h1wnDjDkHp/vwKNbX+Qp8VvNhNZQMV31AQCGstudWZRquAfMb7mPKbbzyJc
	 wieFN5Q+Xuwa/RN8wpLfzvEaDW7eIHpEsLMLtX2jTbIB6+ZYC4Q4OGtihipYahLNdZ/vr
	 b5j6xilvb/xRXJDQZi2sj/nMhvwon9XK9IFkXeH5DdroDtdoSbZqOiv7eZd5z1odZwOIr
	 H8eXA/YbJrd370upA8HhlWSNlJBV9CfkPzyDQSHFqnUpi4NyfvdABJqadKTiw29zVsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725465;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=1dVVxial/vIj07JjXJnD0J/x4csjrONYctR2+0rJv1s=;
	b=bXnwAeT3f7aeSpMmLbhID6m3fplFrxllZwx9v4CMeRfqBMqoyLxzJYtBlFUkr1+hMh/d
	 hab46q71gnDrs1DiNF154wO+dEjrItlPupZEMd2BVeIzln83vVcdWzI3ExO/iv3XYAhZ6
	 TGhv6Uz2eTdGAeUZjP8TkZcBJLE3lX9VVsQ6JZSSNP+k40/sFiCanl45lyarevr/jAGCt
	 Vp3E0wBI8iUvAVQ7ICawRWTQdiEKd0GNKnKH9rIuRw4pjKXvgAZSWREi0zbx+84UO3k7Y
	 WlsOl5LJKVEd7N6+IfD3UebTbQebMrV0uKHl2bSqn2yysEAXH6EbNQAD64sFHENu7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=l6gipwRe;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BDE606A332;
	Sun, 20 Dec 2026 00:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BDE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=l6gipwRe
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jsMHN0TvvzMlGq;
	Sun, 20 Dec 2026 01:10:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797725456;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1dVVxial/vIj07JjXJnD0J/x4csjrONYctR2+0rJv1s=;
	b=l6gipwRe+zA1zh8TIMRSGR4NMEwDtuQYy1TxE8fh5YEac0cdla2/nhCMLUtljY/MHtxjQ3
	Mq0girhSpY7hKWwUmLaxR7ei4RCXxzmtkQBM5hi1vd4LTU65MVvOw/J5nw9T8bnx0BUF7L
	j6BG5fOduvSeafvDQIMRYjmwAIQJnXYPfwio0nxBrx1Mw2xOELEL9eER7zPFtLprxcPRMx
	sT1AOaJvwJeOK/gZrhdZKewgKSR5IS2EYqXQIhiB76Goxd7HHMh4H9f0a0m4q+uwz2uKm0
	EQ6br12lflmTJRFNdNRUa8202uBitatPC67yS4s4ZO7+ECQpNo+fQwATQ1BMjw==
Message-ID: <12cbc1bb-43d1-4df2-ad2a-f21e212916ab@mailbox.org>
Date: Sat, 19 Dec 2026 16:16:04 +0100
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
Subject: Re: [PATCH] PCI: rcar-gen4: Clear common clock bit on R-Car Gen5 SoC
 controller
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: linux-pci@vger.kernel.org, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Koichiro Den <den@valinux.co.jp>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 linux-renesas-soc@vger.kernel.org
References: <20261129154046.277849-1-marek.vasut+renesas@mailbox.org>
 <179683699395.82809.7530941161975621627.b4-reply@b4>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <179683699395.82809.7530941161975621627.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 5b07617ba09f08cf6f6
X-MBO-RS-META: fbhgyonqdah7wwjedmoc1nai598r9b7e

On 12/9/26 6:23 PM, Manivannan Sadhasivam wrote:
> On 2026-11-29 16:40 +0100, Marek Vasut wrote:
>> The R-Car Gen5 SoC uses the controller in SRIS mode, without common
>> clock. Clear the common clock bit from link control register.
>>
> 
> This patch also needs the new DT property that Niklas has proposed, isn't it?
Yes, that is correct. Please postpone it for now.
