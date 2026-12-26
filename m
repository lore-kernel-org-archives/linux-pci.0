Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301960;
	b=pBqybj2nzfTlflNr1PKhh9QiOVNfFNgdW1cKmQOq9PgRkHOaGTu4aAEy+sOp4ilsi4Kt
	 idBb9UKtXiC9F6wBF8X5DndgX6CJ54HUXpf0pc6aY3/pjK2QYBC6YpWPDY3Bh16IK/ZYw
	 ONYEdkd57z5TTHp3d8WpRuf5PWl0KPr5hohSoeNgihq3jx1YXsyEScgj0vgL0mdlsUg+H
	 7piCiurZJmrQ9/Sm8tPQdKbRE6NJjN41yjpHHONtuGUvQBtaVBig9But8z7WS9sko84yJ
	 RxkRNsc4Z32Zj5RNTczoIKmMnrjZ0+S8pn6ncBBRUpTiwjVFybqP1oD0pO2XsVpnwwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301960;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=9W1eTjBoioXG91BloIkAM7WxkV4RGec98j5laNw4rvs=;
	b=dzuyrCC8QgDbWRV8WbiLgZe3/h7QRcHdY1B2nVtIX0POUZXWzULJiQfIwtdXF9GaqtZC
	 jIfh7Q2/h5Fgp+LB3fLu1PvrgULxioMQs2fXy9o2zUnB8JOUlkvly+0hiV01NLnfUfZyb
	 vsYocj1tqOHsXlBJvW3hvaO1UZZ1DmIoDTe/3+Xnp5HnU5gOheRpGVhvT+TQ8q4tAM4iL
	 0UwY97eJ3UVx6tW/Y8fvXSJo9kN+pXKJAVB6nYUqnCVM87jqkN/QfxRmaY7L9NxzVeHQJ
	 5RAAyDI6Y7NMR61/pEOCjrTRVghTo25Wt5XDIzsRkpxzvlJZbe/hq3gw5CUf5qMeJIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MJG5MFGN;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FA1606A31A
	for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 16:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MJG5MFGN
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so2235754a12.3
        for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 08:19:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301959; x=1798906759;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9W1eTjBoioXG91BloIkAM7WxkV4RGec98j5laNw4rvs=;
        b=qky5sG89i4jgMz8RiRDj3FrfqAG9mGtXP6j9t9zboqkZ5a/nkky1s3bP4TJdGh3AG6
         MEc5cFnmut8qGYgek2uvx1dImgJVq6zga6ZRcXa2DGxkAl4iOW0gGCK5ikgxOEl60mQI
         3wOVAFwjYTY5k+90mIUGBpehe34g3LGTpGbK+Uwwq+7UH4seowO1JeNQzMz/MrnSGZzm
         dQryBjLmgcmVBAlhgf+ddc4PUrzz6aY4VBEU4RYOtjeALdifCbP36wf/M/JHVib7mr7Q
         GDsqt0nrk8Nx8P5e5fATFDHVruTkuWYS5zNEvvgOG/EV9LurwjV9ufmtkkFJmfUxaJVM
         jrbQ==
X-Forwarded-Encrypted: i=1; AL+hErF+z2hhexZlmL/W9bMeRyJL6Voh3AUqzA21HIFPEcaxHIWJvvtEPyz8yD13CnJ0Id4ceFLCKd7vu/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Xu6NWhh5Q4TCvr61j0Yw+6Ba/ADaLMZ2VPcIcaEVayN50CyX
	pMNcHr4QZ+V4OQjaFkDiPbMCzsCSHX+qH0R/JIeg7Ie8uXmikYtIDYmOTLgpP0EsQS0DH7JSCz6
	nB+9l110hiJsXvAc5y+1pUG6/PFgWCzuB+unhwrX467wVWOK3vv2nQUJZbmEt6kXGUw8anl1mfR
	BSV9EKn6aCShFrXXQPW60RXk7PA2hM8D2zsgOTHKuATNU9g4ltN72MrFEGrV9gl7fgV2Kwuwi9u
	TjNIi/dPCELMXfAlS00
X-Gm-Gg: AZFdTZeE4AH2zc7tf1nAbEydtwLvWxILOTlPM7IxHCf50KweCJXvQx3T5DgIPkKknVV
	CLrPLZrEk5fADReOueSZ5U/wLmKwqSTI9WlO1TTImMAiZA0VGWYMdpZlhFmJUVDQpIIEwi3zxoP
	gta/KZDB4WTx+8fsRGdxpZzVyBtbYIiwKt180zt/8udr78BNkQA9+2KYfZC616yA0I8MmR/qzIg
	HTerprq4GDr5ywhk+hZ3CZTY5+LXy1EYWiiwFtKzktQTynZKwN4tl2LhV7qTPVjbYaWhz9fDiEM
	YIP5iMuZwAksuYtHjXYlNHjZgGzBamwRfeMAJJ9x+dIYp8zBR6jHOMIwRURBH4Z23oJXIPhykA5
	W/wePlSp3lM42rXBGpWjFRQpxr2F6u9GkskZampuh1T2mc7OzSjhETcwbfsxuF5xdWT+Fw71xQe
	geZdfMRzasKhIyez1+bgWI9/OskGtIEeImveP3sG6kxOTZZWJKqkE0kA==
X-Received: by 2002:a17:90b:28cb:b0:3b9:4d63:6c12 with SMTP id 98e67ed59e1d1-3bbbb4538b4mr11938135a91.29.1798301959416;
        Sat, 26 Dec 2026 08:19:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc60b81e78sm454484a91.1.2026.12.26.08.19.17
        for <linux-pci@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:19:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1d46385cce2so927305c88.0
        for <linux-pci@vger.kernel.org>; Sat, 26 Dec 2026 08:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798301956; x=1798906756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W1eTjBoioXG91BloIkAM7WxkV4RGec98j5laNw4rvs=;
        b=MJG5MFGNqd7aGoCiv1WCJTHcOgo8HSgnfShyd4wS0eD2+Jno7kO3Tcw9A/BL3VYGjb
         VC4JSk/vu6Sda30FlMnA8boROnYH47633UCDZkkS6vlHOmVwm4rTtLtGhmOIKRZzW4bt
         My37isOKcKJF4yarzOTj0sKMf4MmF3uuwr1Xw=
X-Forwarded-Encrypted: i=1; AL+hErFHoKOyyC6ABfCtNLy1X+mCc9KbFAwVZMnegrIg5DxrG5fViATs4rcZgqc4rGA2M29L+/U6ND37zjk=@vger.kernel.org
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr13030889c88.16.1798301956481;
        Sat, 26 Dec 2026 08:19:16 -0800 (PST)
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr13030868c88.16.1798301955826;
        Sat, 26 Dec 2026 08:19:15 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm65822931c88.15.2026.12.26.08.19.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:19:15 -0800 (PST)
Message-ID: <a5abb00d-084e-429d-8995-7c5a7949c870@broadcom.com>
Date: Sat, 26 Dec 2026 08:19:07 -0800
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
Subject: Re: [PATCH 1/2] PCI: brcmstb: Enable the inbound windows on BCM4908
To: Kordian Chmielewski <kudzo51@gmail.com>,
 Jim Quinlan <jim2101024@gmail.com>, Lorenzo Pieralisi
 <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Anatoliy Shulika <shulikaa@icloud.com>,
 bcm-kernel-feedback-list@broadcom.com, linux-pci@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <20261226003226.2560732-1-kudzo51@gmail.com>
 <20261226003226.2560732-2-kudzo51@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261226003226.2560732-2-kudzo51@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/25/2026 4:32 PM, Kordian Chmielewski wrote:
> On BCM4908, an inbound window stays closed until the access enable bit in
> its UBUS remap register is set. The driver sets this bit on BCM7712 and
> BCM2712 only. On BCM4908, the link comes up and the device behind the port
> is found, but its DMA does not reach the memory.
> 
> Make the check for these two SoCs a flag and set it for BCM4908, too. Skip
> the windows of size zero: on BCM4908, these are the ones that the driver
> keeps disabled, and the other two do not have any.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

