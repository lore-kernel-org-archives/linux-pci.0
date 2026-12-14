Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280704;
	b=VBjcogAmFxXq76wQQDIWeVTP9wDbHMqraJ6GxCUs/e25jsDPWbx+iaQbWAzRRCl9Qvdh
	 eNKaD1CaMxRhhpDZCq4wCHfWb+shjr/fZ3t2xkVMxXtQT9ZeVstGMbVfbkQgLiyxbbRwQ
	 XLplGx6HqRi0vmkl3qjTk80BpMdfQ1N6A3YXxEKIR1Bk1SEYabOKKWg2fXCrlFjKNjS6S
	 V8RqtjiDuRltS41bTeHeHkhb4QkfITD+ZMP0VJM4Kg6VYAI7WsCjQoX2ppB2vlH4ZRA6P
	 76LOMBanenJDnzBxpUhEuZfbH1K1JLVMRC3tD8uRnza85TsQEJAzBqOWSRobhfH1Jfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280704;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=3+PiWEvb0347EJtW3Zxh1KkIoUnF07693J+1kNQU64c=;
	b=ZHXLtDA0X5lWxRD2HMLv1RHLK1zM1yZlUEeoUFsP3HTS+7pYH//a8hPdaoAQVEYTmcQg
	 UIMMnceUPg9V4M44rXNTJ82I32PgfUJlz2lc7HsBsV2vbT0u6AoP4Gc9hF1lkeGf1gdVR
	 fdmUWm2XL/+N0stNZ4j0t43RNo3JO4pJS3YxxiLQ077Xj5mm+YTJY/xgSiL5XzDYOewMN
	 blDWghutGYZ1Yk9Drk2l3qRyiR3Ir1XriuclDBI/Kwf15nc2hWk4+pH1ShMIUgGRW236u
	 vh6P2RMFK5q68Be1jQxqEW8ybNTH3DlGwuTFleuvjN4J3Fu8MAFgJkZgfpbbbrbcPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sFJKTueq;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E648E606A31F;
	Mon, 14 Dec 2026 20:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E648E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=sFJKTueq
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jpBpG0WtDz8vgS;
	Mon, 14 Dec 2026 21:38:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797280694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3+PiWEvb0347EJtW3Zxh1KkIoUnF07693J+1kNQU64c=;
	b=sFJKTueqGpQCnlI5+sNNLSQqnPG2vokhS7agX0rYgPgQFFrb8w6Wq6XQnwmEwuId0Cprvh
	gJ5VU3OZO5z7bVnih4DIY319wisPfvBI8yCJjluKgo+ItP3IwwrwoVTJd+PnyLJ0hd6j2T
	qXkq5dEYq+N1JIfVBUoCxe09Ov1I4MWKLo8vSB/GcbIGU6keEI/mbWF/e4mmlU/co2G8ny
	LDFwwSyg3Qz0IjW1tMVvxLqbkxxDFxgpXsk6AzD9eYZ2/lVQlaKesTFsNarkbl7p14/8jD
	gF9SCxhRsiIswECRdmyS6qDAYJsIagDVnkNOYxDVUFdmbPfn9nZO+WIRgkhUJA==
Message-ID: <9ef72f0b-32dc-4aa8-b60b-055b67c87417@mailbox.org>
Date: Mon, 14 Dec 2026 21:38:12 +0100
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
Subject: Re: [PATCH] PCI: rcar-gen4: Use maximum link width from driver data
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-pci@vger.kernel.org, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Koichiro Den <den@valinux.co.jp>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam
 <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
 linux-renesas-soc@vger.kernel.org
References: <20261129154412.278616-1-marek.vasut+renesas@mailbox.org>
 <179683691437.82809.11802319027253565008.b4-reply@b4>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <179683691437.82809.11802319027253565008.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 165f3754ac0529e3a8a
X-MBO-RS-META: gn9qp73tczrhtxydtpucpadz6k1sb6hw

On 12/9/26 6:21 PM, Manivannan Sadhasivam wrote:
> On 2026-11-29 16:43 +0100, Marek Vasut wrote:
>> Stop hard-coding comparison with a magic number, instead use maximum
>> link width from newly introduced .max_link_width driver data field.
>> Note that it is not possible to invoke dw_pcie_link_get_max_link_width()
>> to read out the maximum link width out of the controller registers,
>> because the controller is not yet initialized enough for that to pass
>> in rcar_gen4_pcie_common_init(), therefore the driver data approach.
>> No functional change.
>>
>> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>> ---
>> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
>> Cc: Bjorn Helgaas <bhelgaas@google.com>
>> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
>> Cc: Koichiro Den <den@valinux.co.jp>
>> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
>> Cc: Magnus Damm <magnus.damm@gmail.com>
>> Cc: Manivannan Sadhasivam <mani@kernel.org>
>> Cc: Rob Herring <robh@kernel.org>
>> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
>> Cc: linux-pci@vger.kernel.org
>> Cc: linux-renesas-soc@vger.kernel.org
>> ---
>> DEPENDS: https://lore.kernel.org/linux-pci/20261129154135.277882-1-marek.vasut+renesas@mailbox.org/
>>           patch ordering dependency, not functional dependency
> 
> Since the dependent patch is not going to get merged, can you send this patch
> without that dependency?

V2 is now submitted, thanks !

-- 
Best regards,
Marek Vasut
