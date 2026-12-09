Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830890;
	b=li0vdhc88zzmp2J8p+xjpFaEHj7kgASdL0qNsrDDsG50uuHYkfc4g2ZyjBY6qPaJuu4z
	 lMZ97QavHHxsiOOCL81RGbLXuT9cDaFgQRMfx1gt1iW75lekiA9RtaT5o4izQ9YiooKfw
	 ZLsJfwRXUq+jGiEetNPvU1oORi/qHUsqAd8r99H5CR3IKdQlJ6BSOFFlmYWlFgRqlllDU
	 KN5nybJ9eXEKB0QR9dfvyYyEuEsTaIUtOw/PGhNNSVoolWZB+g2agpFrZ0odtrN34MlAC
	 0/rY2Dz6PtJnMsPGrmdkzGeJEmJNUmxsYrpqj/typXfdptSybNetiAELZVnl/rley7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830890;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=r7kJaTw4ddGOEuK1Q0hDYgNuhOY5BhnrQ3fcQWlQ6c8=;
	b=fEP6ngf5RUZAI0kPkTbwQ2vY7I9edFOSB2GXVMqoROxFMUthe0LDUP9tWFRkpWSQn+41
	 y/KQFirhXtdIqfv00k/GAqpaoz6+n+vXMrjd+z1+Gbobgc5Gwfq7h4gdPMri5/Dm8sIlv
	 SgU6qbUYdWFUWZ7NzhOFGMtVv0gpSBl+O4RtGl7lh8Hk3ZvSjiJ8EXw6kRYbihkeXyXKY
	 UvjBg4hHsDx5qel8WXR3BPVWH0+e6vTyyX4gmSvCVfBRSBuGCeGo/+ibdHu2i8WoORMcS
	 0qg9Ph7dnvbvBrD6D5LekEj2Er4k3YMGJeZOdYkcbf5zCNAVuXnYJbwNitOPSfG/f+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=wfIAxq1X;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D6A606A330
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 15:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D6A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=wfIAxq1X
DKIM2-Signature:  i=1; m=1; t=1796830887;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LXBjaUB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:ab4/gNo/MBLX5KUW/Cqp5wdPZClQ
   c9I9szcA3oSESgghljJ00TMRLrtgVTvv+QdIKR53dVx5fXoSplJyM/QazXq+m1v5+dWRPz8xMdC
   i7J4VfzbN9IXSo8Ww4YV/vwYjcFlXmJPA5VLdLbfFTCzI7IlZXD1Wv4lw3Em59vK2/6fUP8I28T
   9YZ+hEzCYr5II2ercKlKxcOfRVC01Cyn2pimDufXKRHgJLujGYr6Xz5NvTXKqkKQ29sP++3EYX+
   5JoJ119QWmweH1pN01Nw6+cqpCMWBwSSWm30wDaMIeF5fiDzH3GC87/xyJI8fkomFHcUe8Ff1yP
   PIWcceul7HR8jw==;
Message-Instance:  m=1;
 h=sha256:
   HVMntFgWUgigM5GYiSErLAd/OW/zcFVaS1fX9DYOj7M=:
   r7kJaTw4ddGOEuK1Q0hDYgNuhOY5BhnrQ3fcQWlQ6c8=,
  sha512:
   1YNg7HGqEGovkKRNUQ7eRFoWj1x/5p/oHq+fWGC7+eCfeXLPzzI1grw5VOTp9Ss0rIzAP2VTiUGAjTMXx7W4ZA==:
   rv9F6AC9eJYnfKUnPpC+EA6aIX3+bk1w6KYyhVwQE1qQBK12rGKkQkBLTBpYjgPoTUpsYOw7/q/A5ZiN9dub1w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796830870; x=1797435670;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=r7kJaTw4ddGOEuK1Q0hDYgNuhOY5BhnrQ3fcQWlQ6c8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=wfIAxq1Xp7L+Sl1KtDK/vlwmwSPO1+VzysxR6yejV+8hFuXY3SwjBa0Rfa7qm288
	 Or4gVMJbmbonNX0sLjHKgV6sTeTv02HJcqNPOc+R8WZs2d4MlOQ+QwDMXH4c5gAE0
	 q5iRbz5EGGKjjWGGd9leVgyUcTuMnSRc0ezYmAC3puPfea2Ly4oMcUeCkdgQfp9/m
	 nT5w5iJjEMeDu3fjNyyb/2jYl2SYLZnHgBbQI1TFHcWY2ea/zsUFk9gzJ5+XxUdDe
	 2MDuIc5w0GgpPralFsDIaQ+SLsXSrPFO6sVWfPRjRB1yeESozpnIYGrbKLduKeqsy
	 YqAsaktdEczpq7vM5Q==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue009
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1MdNTs-1yAeXd3bGa-00iXYz; Wed, 09
 Dec 2026 16:41:09 +0100
Message-ID: <2b5f95dc-2a58-416e-9e8f-492f36699cd6@oldschoolsolutions.biz>
Date: Wed, 9 Dec 2026 16:41:08 +0100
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
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <4CC29CA25B115432+4dffed77-f546-45e1-b801-ec44dd1ceb27@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:PXlPn5PPZH0prRi2VUg4aPDp/kl0EDb5GuRVQJG+yGJUgnDkmDS
 OjQEu9LHZH2WED5R23gllvOJAn3ZBOdyTb1ZPgoi2IW4Ls+nJ+Em0oMVZ6xq6e1Ly3YtuBN
 sbC2VT3TRJvzkpz3KFEUvpqJANnvGrieWQ+k7vaaDPEfNG7vk4O/Zo00sB1xFgrhsvGzu+t
 dTba+5VT7Iqt6IKDomolA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+hlKW8Is658=;68GVv8n8Hog2grthPBrYLjpQ8j0
 XzeGL8MIfKN7jsaZ0ajzzsoqliF1CVKMkZUIDTqXlln9tYUCRDtMGyW30Yxwjyc01tfbFaXmj
 OuCj8+9kJFaFyjXDof/CpBkF7yxYczfA1lBJ7nyhqjduOEJywiMCN6Pdy32IYtBgIeiSe0jZ0
 rE7+/XQuE+E53dn/VOzIS+CrLtrCGNeL+2+RzrInf7Za03Y4tml2n5OyITvkrXHE4tk/6Tc0z
 gvOpM7qcr2TTTVgk4dh/npTTg8+c0oYp2nZPk4kfjsFob8f95IAYqY54pqi/YH+AnK5Vr80i/
 8ADRuwB+WaO+VLIjpl1pe8RQspee3x98sabhKPK0LPGAT6Q99WXE8JTmLJo1FGhtnCnzXSw+m
 rshXUsY5kgC3QC9vtDVTrSToMSsxS7yMc7pcJ6BkGUyfsQ+4rZdxjVrXEl6sE3EUixifbtyqv
 HhFIVjpGZcPIVIbLcW7FUgh9CYue+bktQWGMVQJafq8CnOKnOJAT4/j+UkDHP9aTQKthK19hL
 yHuEOd+6xDxaiqC4Dx7VmaheuhBGNBMivL9hVWZWXC7+/B57Liqo+FnPzU9nePneHshUDQWC3
 9jrLqqRvSNtyRQi6RPhEoUAxZF3ncUpoY8y3BcO9rmCREmkkXM0FCueFF9qglUtXf3IpuD9E7
 G63Or6FPYAMlG6p6DGyWppqXtWj70QL5sPK0Dz9BzMQi+naxCvCjMK1X3CRoFiLsXn7Yucsvw
 2xsOAaWXaATLsrSH2EtKWr0R38M36f/xH2IOmgPutZHnpHSrOzUMuoS9yiR1WWtGaKqvdT9Ao
 I7YQLuaQs4Y3MwjE8AdEWt+X8Ys0fj7mXLDIQwuMJ7hbxh3DnaOAiXhEG0GuehU359XlzshiX
 U1ELOkGH7Vj1QNSUVYHrFnnwisO2FBWWY+cv1fC1QM6zFdO/q8HW0A/fXRTqX4Hv970WMkAFD
 B4jLF/PECoSmH/WbPhkikWeCmoXMY2pKaXb1ANVf6NxQGhqb1Q6/tuAezGqIgjM7s9wbJovoe
 BNZXD3TG2yuVO2JyiJcQhsEycSxXIPUKBCqyBVrKg8zOs0HUkWypYbCOX8Oa48tGM87eqUu+c
 E0SKTOf99MwMTrJZh+0xiUpB8zyr9286of4U8U8GM5svyeSbSvRfO1F41BtFMdhGh8kUJadUm
 lCdKPlQUCaqmZOw2SLMV9/XrRbbqTNSg3qburf439f9OsjSUMklRvF7jnXpgy06kjiRWhO16L
 dYd4re+5p6b/kOs+V8lpPKz8AhHqXoMX0CtUNr0P/J0rtFMG9zstGX4YRGFNr1zUj4ERSOb1I
 5kHDkK4op6H7ppQSPIWfx1PM8UBDLspnLSdTbcMdJQCEH9anXLqNCReEKRswnw/GGh3I9khnG
 rE6Vr0CTINQi1Fz48A+5wSEOmR4dGBhNEtFNZI59s7RBTiGaEiGN6thVid3m5aeDj8EAqfnsx
 +o451tu7FlU+tUMvZ5E7NR4yiNNM9frjmLZkW+QoQcG5mHD32GUYbnO0ieoUXEl93AJ2Qp6CW
 84JIeuODRDucRKBwudwfhstUWQC/tMSMiBoKsTqsIeLJTryzTCqOTT6y159qhH+PhoG5Xkcbj
 138AvW+PhhCKSpypv4WKUGF4a7smGHX7ETFOlmtXTl0aPY12vCcy1r0/WephW91K1vcuBF9AF
 vRSgw43yvUs2JkJF9DryeedASfIVe1fdqzMtLA+cvp/CmcCGlT0Gc7rRAUxLxRXjCnzgfb1En
 mN2wRkSZMlu2pYLlswgU03yIFybAgx6ITAyj+6wBVc0QUCwEs/ZqmgUhhljdjrNWFkPIincA0
 b2KwbYF1cGA1XJRcP+nrbgaxgb37ehoT6XnrKlz6hI+hQx5Uan7lyjDv86gbDJY7iQV++cL7J
 cDT6pV7MGNawrxXd46hpB54niPJpUFwAoE0/7WX1GWya+JvR1alsWXuQwAXcwcj6RZeaKQkZk
 OcKKcw0jMHlBjmeccPgXh55mUwI4H1XqH4YHFl82vEB9KpSXsgmUQSrIG2QF+a2RRnEnUGzVF
 bzDufhP1XLkAP7ipyxidWeL6wdYGQalrcJfwdmq7czHxMOEE6yakNYdLlseX5yKhMQVYM5CEY
 PqFH+H0Xd5DnD/gGvn+9/O9GqV4/Sf1HtDq7xtKeCsdQd2QEg0FbljYDwmifUtT3kVoYkX7IG
 UvH3UJH2n2ZhGlTBaYAjoxg/R9SJiIbnjfEwq820K8xEtuGQ8XI/4HyDLcCE50zcrP5PEoHAb
 E/5TeC2U3O5Qjh9hULnmllO+qznvymp0NahkWwxuj8cNcxwUDU4EY9NwXwVbsx6gRPKOSEy4b
 6gmyiYXOKYo3Bu2lj5/2HdXu1mxBd8JXULZO4WKShIBgjZxkqkrLL5DLni6b+hMF84Wr0z7Je
 iRdC3IvUyI2VSPB7txGF/FauZ8JRqbmwbj0QjIQci/RAdLPbU/JdDHbHdPFO81sXGsco33s0m
 uE1ULXSHjijRNfbS0Fm8DIJU3tCtBPL60/vvfp6rUbwXh3GA1dztmVryj2LCDgukfDviyc0EI
 ezWZ5hUci+Q7RrZ5VMnPBmf96sflDC5CbY5J8jTUos103/FuI0N43RMkYtkQXUWfCmwFfx3QQ
 o37yKzViVuVmCT4UNQIPfd3j6mJotNVpCDlavkXUT7DVB0o7u1xDimID7QRXujPSYsNDezRZF
 nMAtfXDrFAGXTUh3C0dRKmKgxVK1jVo+/PKXz/wwcKu7kJ1V0tcPtoSb8mqcOpoVOLju5vJFv
 JB0gfaIoqIDwYnt9BZsOcqKdFR2T3iae6NN54C8x0AVuGCXjDb2StIqobMuZ+9qBLHF36mz4g
 SEJVp2Rs3uSSDDz2Hs/ta8Uxuzs/BTkYDUnpRy6NTPmjl3slQExsynpR2OenpKMPO8cTBKDPb
 E2SCYTbD/zG0eZWDZm0j76EAeHWewoI5XZnCy2PhMjTt3+UakbNNRPChNH0LPdl3r7Hk4SpgE
 vOtM8Uro+g==

Hi!

On 12/9/26 16:32, Xilin Wu wrote:
> On 12/9/2026 5:35 AM, Alex Robinson wrote:
>> Since commit d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable
>> Root Ports on non-x86 platforms"), suspend entry crashes on Qualcomm
>> SC8280XP systems when a Root Port enters D3.
>>
>> Keep PCI bridges in D0 on SC8280XP until the controller-specific issue
>> is understood and fixed.
>>
>> Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Por=
ts on non-x86 platforms")
>
> Hi. Could you check if this patch fix the issue for you?
>
> https://lore.kernel.org/all/20261205-sc8280xp-icc-d3cold-v1-1-931b141891=
f5@radxa.com/
>
I did, and its not enough. Sending the root ports into D3 crashes the SoC =
on X13s at least.=C2=A0

with best regards

Jens

