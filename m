Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868590;
	b=gH6TWZSVstRQseUUqqx9/09h2V+7vboOfGHZzHZjPv+WNZJgr3afBzzEgiEAs9Yasm8I
	 Y1nuB+wnP397U+Qi70ylfAghe7KQ2Y8CcXl0fBqv+kwH/C2PrhG2kQ3YroDOMlwKwPU6P
	 btkJB/fYNKJ3MWI4lLn2sRj6SXUrNHOCi5L6UGf5GIQFwVPfr352jmNasrm5i5Uwz23PP
	 eIvQENobQgD+7CGuKC+uTkhwLmIZ9euNxchrvlpc7aJZfb6D3W6bDbcxS+0IYmP4Gl+Jz
	 ZBwmk+G5Hq8HTSfkMQ4THEvKJxhT+0wqbhLirvZphl7oSBooH4wEb+I6R4oKj28bZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868590;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=90ce1U0HkTc8FxtHfp6pNvrnJgCy1cGm/ohJlPNRdwY=;
	b=c33vXbyHbO7lHq69aR3kRLxA9hSlo1c1SJ0BC8WtozLAYLF5w8PRluePE616C3AILgQe
	 Hoda+T/0/+nRcHyO0T7i7s4dBZQ7VuovPTvbdKTFlalKt0ugMepBWhKOuIYCqirbq9uzC
	 DtbWs9GgWRCe0XECW8dg+cb1TKYQp+mkSxyItjz88NVxzxESupOjX6Q7CN812lOopH0Ov
	 kZH51ARw/EzQBXgksvNNpSv1JKqxrk5Bjv2LEHIFoCeG2th9erIkzDtIsE7iZ3Pafd/x6
	 OK+54doyqIO+KxZZVjwi7cRs+9KollYmZhfi47xUiJ2hQAESq1n8xarhHVI/yzuk7bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IiFj6N1K;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114A9606A31D;
	Thu, 10 Dec 2026 02:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IiFj6N1K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=90ce1U0HkTc8FxtHfp6pNvrnJgCy1cGm/ohJlPNRdwY=;
	b=IiFj6N1Kk2pA3x64S0miXTmn3RAd7+DMCm7UDHEjOptHhpckrR7IuQGetjHz/8
	8NqPlu4BNUNh7lLYckN5K+yGI2QiR/hGwbDiLs3fY5hCusiyVOLTSvUwcopOzBLQ
	1ryLLJu7dePBI9xvwsD/m8sBxn2rwDPbItiX808tLXbK4=
Message-ID: <ce6e50cc-0ea2-4c85-b1c0-501d6acd9e62@163.com>
Date: Thu, 10 Dec 2026 10:07:39 +0800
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
Subject: Re: [PATCH v2 3/3] PCI: meson: Remove redundant MPS configuration
To: Bjorn Helgaas <helgaas@kernel.org>, Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 Yue Wang <yue.wang@amlogic.com>, Rob Herring <robh@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Keith Busch <kbusch@kernel.org>, mx2pg@pm.me, Lukas Wunner
 <lukas@wunner.de>, Frank Li <Frank.Li@nxp.com>,
 Mahesh Vaidya <mahesh.vaidya@altera.com>,
 Ricardo Pardini <ricardo@pardini.net>, Shawn Lin <shawn.lin@rock-chips.com>,
 =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Myron Stowe <myron.stowe@redhat.com>,
 Jon Mason <jdmason@kudzu.us>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-rockchip@lists.infradead.org
References: <20261209225815.GA1680263@bhelgaas>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <20261209225815.GA1680263@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PigvCgD3v1N1CRprnjo+LA--.25948S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JryfKryruFy7Gr1xZFW3trb_yoWxuFy3pF
	y5XFnYkFW5Xr4ruwnF9an8uaySywn5Ar17Xr9xW34SvF9IyFyUJa42kF4rua4xXrs3G3W0
	yrn8W3y3X3WYvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UemhrUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BjBZWsaCXgQ2wAA3b



On 12/10/26 06:58, Bjorn Helgaas wrote:
> [cc->to: Hans]
> 
> On Tue, Dec 08, 2026 at 03:21:31PM -0600, Bjorn Helgaas wrote:
>> On Tue, Oct 20, 2026 at 02:28:57PM +0200, Niklas Cassel wrote:
>>> From: Hans Zhang <18255117159@163.com>
>>>
>>> The Meson PCIe controller driver manually configures maximum payload
>>> size (MPS) through meson_set_max_payload, duplicating functionality now
>>> centralized in the PCI core.  Deprecating redundant code simplifies the
>>> driver and aligns it with the consolidated MPS management strategy,
>>> improving long-term maintainability.
>>
>> *Sort of* duplicated.  It looks like meson_set_max_payload() has
>> always been broken because it always set the Root Port MPS to 256,
>> regardless of what downstream devices supported.
>>
>> This series makes the core smarter and less broken than that, so we
>> should definitely remove meson_set_max_payload(), and removing it
>> should actually *fix* things, e.g., downstream devices that only
>> support 128B MPS.
>>
>> We might even consider a Fixes tag, although this area is sensitive
>> enough that I would hesitate to backport to stable, at least for a
>> while:
>>
>> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
> 
> Can you chime in, Hans?  I think meson was previously broken and we
> should say something like this:
> 
>    PCI: meson: Remove dangerous MPS configuration
> 
>    meson_pcie_host_init() previously set the Root Port Max_Payload_Size
>    to 256, which was an optimization as long as downstream devices had
>    Max_Payload_Size Supported of at least 256.
> 
>    But if a downstream device with MPSS=128 issued a MemRd larger than
>    128, it could receive a completion larger than it could handle,
>    resulting in a Malformed TLP error.
> 
>    The PCI core now increases the Root Port MPS as long as it remains
>    less than or equal to the MPSS of all downstream devices, so the
>    dangerous meson optimization is no longer necessary.
> 
>    Remove meson_size_to_payload() and related code.

Hello Bjorn,

Agreed on all points.

meson_set_max_payload() always programmed the Root Port MPS to 256
without checking the MPSS of any downstream device, so a device that
only supported 128-byte payloads could receive a completion it
couldn't handle.  "Dangerous" is the right framing, and the Fixes tag
is appropriate:

   Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe 
controller driver")

The MRRS part is indeed only a rename plus comment and warning text
updates, with no functional change.  I've split it into a separate
patch and am resending the two patches below (the second is purely
cosmetic).


Best regards,
Hans



> 
> Looking at the patch again, I think it's kind of messy to mix up the
> MRRS changes with the MPS one.
> 
> AFAICS there's actually no functional change in the MRRS part; the
> only difference is the rename, comment change, and warning text
> change.  Those all make sense (at least to the extent that they're
> meson-specific, which I doubt), but IMO doing them in the same patch
> adds confusion.  I think it would be better to do them separately and
> decide why meson needs it at all.
> 
>>> With meson_set_max_payload() gone, meson_size_to_payload() is only used
>>> for MRRS.  Rename it to meson_size_to_mrrs(), update its comment and
>>> warning message, and drop the now-unused PCIE_CAP_MAX_PAYLOAD_SIZE and
>>> MAX_PAYLOAD_SIZE macros.
>>>
>>> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
>>> Signed-off-by: Hans Zhang <18255117159@163.com>
>>> Signed-off-by: Niklas Cassel <cassel@kernel.org>
>>> ---
>>>   drivers/pci/controller/dwc/pci-meson.c | 27 ++++----------------------
>>>   1 file changed, 4 insertions(+), 23 deletions(-)
>>>
>>> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
>>> index 8559d132dcde..48e88e425474 100644
>>> --- a/drivers/pci/controller/dwc/pci-meson.c
>>> +++ b/drivers/pci/controller/dwc/pci-meson.c
>>> @@ -21,7 +21,6 @@
>>>   
>>>   #define to_meson_pcie(x) dev_get_drvdata((x)->dev)
>>>   
>>> -#define PCIE_CAP_MAX_PAYLOAD_SIZE(x)	((x) << 5)
>>>   #define PCIE_CAP_MAX_READ_REQ_SIZE(x)	((x) << 12)
>>>   
>>>   /* PCIe specific config registers */
>>> @@ -37,7 +36,6 @@
>>>   #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
>>>   
>>>   #define PORT_CLK_RATE			100000000UL
>>> -#define MAX_PAYLOAD_SIZE		256
>>>   #define MAX_READ_REQ_SIZE		256
>>>   #define PCIE_RESET_DELAY		500
>>>   #define PCIE_SHARED_RESET		1
>>> @@ -256,45 +254,29 @@ static void meson_pcie_ltssm_enable(struct meson_pcie *mp)
>>>   	meson_cfg_writel(mp, val, PCIE_CFG0);
>>>   }
>>>   
>>> -static int meson_size_to_payload(struct meson_pcie *mp, int size)
>>> +static int meson_size_to_mrrs(struct meson_pcie *mp, int size)
>>>   {
>>>   	struct device *dev = mp->pci.dev;
>>>   
>>>   	/*
>>> -	 * dwc supports 2^(val+7) payload size, which val is 0~5 default to 1.
>>> +	 * dwc supports 2^(val+7) MRRS, which val is 0~5 default to 1.
>>>   	 * So if input size is not 2^order alignment or less than 2^7 or bigger
>>>   	 * than 2^12, just set to default size 2^(1+7).
>>>   	 */
>>>   	if (!is_power_of_2(size) || size < 128 || size > 4096) {
>>> -		dev_warn(dev, "payload size %d, set to default 256\n", size);
>>> +		dev_warn(dev, "MRRS %d, set to default 256\n", size);
>>>   		return 1;
>>>   	}
>>>   
>>>   	return fls(size) - 8;
>>>   }
>>>   
>>> -static void meson_set_max_payload(struct meson_pcie *mp, int size)
>>> -{
>>> -	struct dw_pcie *pci = &mp->pci;
>>> -	u32 val;
>>> -	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
>>> -	int max_payload_size = meson_size_to_payload(mp, size);
>>> -
>>> -	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
>>> -	val &= ~PCI_EXP_DEVCTL_PAYLOAD;
>>> -	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>>> -
>>> -	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
>>> -	val |= PCIE_CAP_MAX_PAYLOAD_SIZE(max_payload_size);
>>> -	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>>> -}
>>> -
>>>   static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>>>   {
>>>   	struct dw_pcie *pci = &mp->pci;
>>>   	u32 val;
>>>   	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
>>> -	int max_rd_req_size = meson_size_to_payload(mp, size);
>>> +	int max_rd_req_size = meson_size_to_mrrs(mp, size);
>>>   
>>>   	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
>>>   	val &= ~PCI_EXP_DEVCTL_READRQ;
>>> @@ -363,7 +345,6 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>>>   
>>>   	pp->bridge->ops = &meson_pci_ops;
>>>   
>>> -	meson_set_max_payload(mp, MAX_PAYLOAD_SIZE);
>>>   	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
>>>   
>>>   	return 0;
>>> -- 
>>> 2.56.0
>>>
>>>
>>> _______________________________________________
>>> linux-amlogic mailing list
>>> linux-amlogic@lists.infradead.org
>>> http://lists.infradead.org/mailman/listinfo/linux-amlogic

