Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997479;
	b=HQ1qh7hRnU3x0Y1x4Rm2RYe0ems2BU6QXUil7L4ZC1HtIu9V6sGXGq7njyOkiz0Hj2/n
	 vAhsyFgG30Mc6kDnFAyUhlP65S5YmHFh9UJV0OQErnpjOFg7NAcCpNQdzC20ZQvkD5NQM
	 VGIcQd9OtJRBqgcuhhwvMX39n5XD14T0fKzLsbumgX1cpL9sZ7xczFiIs2Ty7v8OfgqVp
	 QTP9ZdI7YFWS9sO4pbaHqu1LNbN5zjplRiSyyRIFoHi/NhTEGXroPNdRu/oo3PQCXWFXI
	 frRdS8eMeLoX8jwxnGk7NF+vWCoeF1R5nx/pNg1zqTmH5WxTbrDqaWycMiYQppq7B1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997479;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=gs8E/h+hWPP27R9GD7QM0meVeq35Zl8h8rlSx1YJnnM=;
	b=w9H92uduooQWzCoW/6AOarLDri+ZEXMrP9h1U4xqpXCNf7sZTSdpd8lWIbmT+DWedoN4
	 kcTqjsS9flGjj5NbQuTRGxoZQYDEEF3hS1TDex6WbsK/WrVSN/UFyUdi3EVZCFJCi7TOp
	 PgN1CDtpOPZFH5LVgpWhpalwt0xMpJKVq3kMCxzZpKZkVNTugfYyt6ERmrcdBD51pxhFr
	 qjA9OZWyCO6r9dCBYR/sQt5GZe15UQZwKH8gV1kxNttzSlP6RfCySCKLqTotPQEyW7idD
	 4/rIzK/61hNwj3nWEywSx4mr8Cg/q76Aq0PEGYS6QkHyt+T5qTUaTR1K8iBuoO5+bDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=kXsuswqe;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8092606A331
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 13:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8092606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=kXsuswqe
DKIM2-Signature:  i=1; m=1; t=1796997476;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:DDU/KBT6k91EFGNe6ttBlWwwZB86
   wQCrCajlq+7ouvjJOJC9AZDBmKpSm1PeclX8TRQ/xYwUc8d+FLiJT3s+CPSL+TN3f6MBE/kFNxb
   T0ZAk5/c8f3yLO0/QRsn+CVI8/11SY1driS6S9twN3uwoffdvKYwwcd7Ycrerahgq9/Ia4/IWRY
   7TRU/BwbQu9Yqb9uDqKbMYgIkHPbXA5QAnDnEwU+53n3+5jsw2OyTNY53YRgQB4jwy5KtHKH/zB
   M2xm/O1M30rdHAHJqeY5FwP1G+G4PKD1JycqnvHCoI2xXaPHWlqhImAZYct5yBnsi7V9F8T/J/z
   TE1PYZ4T9ALs7g==;
Message-Instance:  m=1;
 h=sha256:
   yP9Rl9h8mBVAb9oEBK5FmSsvG81HWWlcSTbMuM0/Jcw=:
   gs8E/h+hWPP27R9GD7QM0meVeq35Zl8h8rlSx1YJnnM=,
  sha512:
   KwECRspA5vUlg4663jP4YfeRz8ErszEXLGP4stTt/KkNSKNWyrHRFGyrKcZnCxOae5fb7MABaZzRHjKmRZpi5w==:
   dLbzR68ttzMRQxoO/cbrSrIOnWHJMLQKMxOgnKKQEp2j0lSot4duwid0LumkibgldMs6Doz1kZ+YM6BrRV5iVQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796997442; x=1797602242;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=gs8E/h+hWPP27R9GD7QM0meVeq35Zl8h8rlSx1YJnnM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=kXsuswqeTWMoXrbfFevu8j2uNuBgWQqqwX2DgjaUtmZUPm0R8LbMJ5vP67RgpG0x
	 eXhLT6kXO1oMvo1Sx7TDh7waF6gaMAzIIG2yP0tNg8elriTrH3Oi0s3ULaL1pu+g2
	 ZbOdC2Xtp2WviveO0MT8Q5yFl1PiJcTYZtcoqFMPNh0ELSaCFaplADIZT6VwwpeVc
	 +Ib5VywIv/WtL3kfBWfJW+vIrF/tOTjT3hayIiJ5FnykuYTcvqbe8SBVX6AjZsD9x
	 Ig8AEjYSvcp1JJuHIDqS05Gf87h8AtexPFDCPRXbzhGbD5fPPDLo0GaRlRTkSuGAA
	 caMoZpZzNCDcn5H6Iw==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1N2lv2-1yYZEk2VhM-011mOa; Fri, 11
 Dec 2026 14:57:22 +0100
Message-ID: <4d34ae84-7445-4ac0-99f1-c40cf0255294@oldschoolsolutions.biz>
Date: Fri, 11 Dec 2026 14:57:21 +0100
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
Subject: Re: [PATCH] PCI: Avoid bridge D3 on Qualcomm SC8280XP
To: sophon@radxa.com, Alex Robinson <alex@ironrobin.net>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Steev Klimaszewski <threeway@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208213516.3216-1-alex@ironrobin.net>
 <20261208213516.3216-2-alex@ironrobin.net>
 <4CC29CA25B115432+4dffed77-f546-45e1-b801-ec44dd1ceb27@radxa.com>
 <2b5f95dc-2a58-416e-9e8f-492f36699cd6@oldschoolsolutions.biz>
 <065E07ECC0CCDED5+d5de9df7-e6e3-43fa-9db4-aade09096e22@radxa.com>
 <223af000-d87f-439a-8db6-4341a6e2b4a8@oldschoolsolutions.biz>
 <06AD715873C87458+d3f31f99-4a6e-44c3-81ef-9dda3e523b97@radxa.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <06AD715873C87458+d3f31f99-4a6e-44c3-81ef-9dda3e523b97@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Eh5g0kXIplEFUHWXebB/yCkNcaJd+233q7pnuN760wYINa+Upyj
 fa752FtE/vjnnDli+P7DQhyGz+CmtI2zN0WSNvp1IrNbpRWklgq+P4/VS9BiSXteP/EmnTn
 JsHwBoyOXdTNxIY62XLPeAeqpEzLoPMz+LSX3gHLI7CRTCTVlJtHLQl075YTWTbe6/9kqbl
 m/Mdyo3VlodSYaymjWERA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:SX203F8ZCi4=;aXsigiuidV9PYjopFELu3SyxGVe
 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

Hi Xilin,

On 12/11/26 14:19, Xilin Wu wrote:
>
> If you mean this patch [1], it breaks AOSD here by causing the board to =
reset every time it tries to resume. The power usage during suspend is exa=
ctly the same with or without that patch.
>
> [1] https://lore.kernel.org/r/20261206-sc8280xp_gdsc_allow_poff-v1-1-4ff=
a9a8a9e7d@oldschoolsolutions.biz
>

yes, that's the one. Good to know it breaks AOSD resume on the
Q8B =E2=80=94 the X13s only got away with it because it isn't reaching
AOSD yet. Since RET_ON already works cleanly here and gives the
same suspend power, I'll drop the GDSC patch.

Thanks for testing and pointing that out!

Best regards,
Jens

