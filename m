Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677015;
	b=v0shWrLWrHdyXrtLp/wKwSZjGwmhOoR0ZwLQM7GBgoRAsq6zTGQQ7XWATh9SUU0qbMbW
	 9xSRyDPKV7HBCAFLUWN90qq8/dG+m9IUrlcSdhV97JwajvKtoYUVmOu2e8yRkYUCd/eNS
	 vwtd7YoMPeMWfzoV/GL/h1MrUZ9pINRvR42J2yhnPMKR68VDaj2xAsdEN7l2QqK+G9is4
	 ZnR1CX+XnvjwB4OO5mfylaCkhpYp+SQepyqSmQGtMMHjw6fsIYOzAD8ndGrHqlV3J8z/Y
	 4glmQa7nxPW1nWWU83YxkeebcUA8k/gwPN95muXGO3Psvr8kuuG+lN+xzpkpUzTJtJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NZgmAEV9zlA7h9UroMCPXYtxcHrj2Ch7QAfU/gO+XBI=;
	b=rwx2Hg1Wj7Pgoy3FMltCp616MovL0bZks7Dweyz0o2qgLLRglJCVwQkmSS7eQO9luqiE
	 hakwool04sdWaAzX4aGe79ThGRCheblKUlWD4abmJmltUfCO8UdSCrpJ/gqQTHkmy6iwo
	 7BXSFINZuATifBTMKeql4RW4OutxjbVqwl5rqbvuBf31B15VK2IEp48yA7mHz2fOZOklo
	 DRzR8B2ixKZ+oDbCfowm+q361YY6uTSqpLLKV5Shz+5dUuLf0a/3vUXiT9etKAclUGqNR
	 WcyEeB4iU+MMoXmyS+J3jHype3hdTrerphWjH56BpPPNnq18VOQ0hrHeCd82Lbkn9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=j6WFqfeG;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7818F606A335
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 20:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7818F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=j6WFqfeG
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4cde045b023so2329089fac.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 12:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796677013; x=1797281813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZgmAEV9zlA7h9UroMCPXYtxcHrj2Ch7QAfU/gO+XBI=;
        b=j6WFqfeGd/X/4BWbbTfICFA/Lp//9KzWO2E8lwrHPvOhjiZsXh7lgoWgpXhVs62I0e
         aNOaTxUVKagI2UmJDMZg6TMXq3b2psDqZyjgHaq3Kr6Mie8onKNuujnwevURQDHGI7Ac
         xf53AeOfkwbMdM/L5ilwUBz2b3xgohcGmiM3tpNdrRYq3zw0jYIg3z8TE/A7LAtdxpI3
         XBHBr1EbFOBmNFy47kFPu65vWmhJZ0xzb0dJzC2j3n2Rf4TL08S2waOr9Oo0RKstAT6W
         Wt3AStpFAawWNN6rk7/cETPXSXXPhzAptrrtPNaCwhdXQHr7ZK00F3wL9NsrreJd6ECZ
         m84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677013; x=1797281813;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZgmAEV9zlA7h9UroMCPXYtxcHrj2Ch7QAfU/gO+XBI=;
        b=FeMG4mTumdW3q11PQxqyr2jkU+0YweERR9YKjRIqGUJYDY+37+saq7c0rTLDYjp+j+
         W3WHa+Rl5oYGExac+zFXiOpo8g+0TTBtB/N1zi3LotWZw1TU2o2f6hANrcC7a/B4KPwF
         X0AtM8jpuS84ypLbfOvknjcyt2RNTHAAhB9e+mjMkHj18QDcjeXjzBoGDN/5KB7uEwcS
         zdUWWxLU9EYglLKyUjBO0gebyZmlyaKqsQ6YqxeuglMtEee41XyhQYU+psf0MNq3njc9
         PM3TO/FiYO4WSXa1t5pM94occZDfnenyVVnFkCDrXwMOUiORgIeCWw3ItIaQHQ2FqdnF
         8pyQ==
X-Forwarded-Encrypted: i=1; AL+hErH8iZ+gFbZEkNe6lPGzWEWdckAWmQz3G1v3RutEvWGkCfoneG9ap4yT/4Oa3giNpc4zCuN1Q/7LdrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/bQFh1TELcvFuF509PLmTizb3hmFWQbIMwmJfCwj6UmwbXMta
	GANEYHsp3+WAbpm9CGdmonWo8yND29U/n4vbqIXrsnb0FgjhgJcL/iEy6VoNi0vY9OY=
X-Gm-Gg: AZFdTZfojldoyTWg+EgKSxmowzH9Mf6rmakkMv8cUQwfdyBoEwDHXAcdeEy0MOIvklE
	1VL3IfbeEKameAEAYJ2Jyv/QewZ3CtU/eUIoqcyM57zjSWNHovsGfN3PlFLOJjTpsEZU+6IBVxN
	uFlWWXK5UpevAlqSTWzuy3jQ/98HLwhQL1nNQzp5NJiwdrRdpftmVQqMWxCMGYkpyMUkTFBuhkD
	CtSJ7f0mFdvNBZMSKes8TDAOGoiDnmExC6H1mhCnZ7CpSRDrNWAmxpxHnQ/4aG/VZyT540IniX5
	tFxHz9HtxcbgHmQX0GjgMdPw2lKLXV+DwnMHzeg61vwf1PpGdXfkC4+CWKziFbc7Fh+yyf//OgF
	tVovD3x1J2T0/wqdB/LNU/7yNjQUxTKx+aIwlvgeVA+NchjaXRdbfqwBwC1/iMhqO9CVVTqshKl
	1okrOwfHAQX6Fy0BlzEts09x+dFNxdKYQn7eso/lQNrGY7AiAXR2T1tLB00CHLvgAu9PnCe8usH
	PJN1Mu0OZSfSf1nwnE20AVC8m+LqYwaDMn748JBdFHIiWU8I3TKSKtPPTie2SKV9NqypXI04apl
	YrmdYPkTpJnTYOddA9iIJA+XKDwssn4=
X-Received: by 2002:a05:6870:8dc3:b0:48f:e21d:f751 with SMTP id 586e51a60fabf-4e3d85a32a1mr9130933fac.58.1796677013336;
        Mon, 07 Dec 2026 12:56:53 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3d5easm8086268fac.1.2026.12.07.12.56.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:56:52 -0800 (PST)
Message-ID: <465a7126-ecd8-4bf7-ac8e-acdc068176aa@riscstar.com>
Date: Mon, 7 Dec 2026 14:56:51 -0600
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
Subject: Re: [PATCH v4 2/2] PCI: of: introduce
 of_pci_update_endpoint_node_ranges()
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: bhelgaas@google.com, krzk+dt@kernel.org, conor+dt@kernel.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Andrea della Porta <andrea.porta@suse.com>, Rob Herring <robh@kernel.org>
References: <20261205233426.GA1163688@bhelgaas>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261205233426.GA1163688@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 5:34 PM, Bjorn Helgaas wrote:
> On Thu, Nov 05, 2026 at 03:24:12PM -0600, Alex Elder wrote:
>> Commit 407d1a51921e9 ("PCI: Create device tree node for bridge")
>> introduced the PCI_DYNAMIC_OF_NODES Kconfig option, which creates
>> a devicetree node for a PCI bridge as part of pci_bus_add_device().
>> Its successor commit ae9813db1dc5a ("PCI: Add quirks to generate
>> device tree node for Xilinx Alveo U50") shows how to use a PCI final
>> fixup quirk to also create a devicetree node for a non-bridge PCI
>> device.  In both cases, of_pci_make_dev_node() uses an OF changeset
>> to dynamically create a node populated with appropriate properties
>> and apply it to the live devicetree.
>>
>> The dynamic devicetree node for a PCI device will include a "ranges"
>> property, and a new type of 3-cell address is introduced for use
>> within an endpoint.  The endpoint's ranges property will contain a
>> range entry for each of the endpoint's BARs.  The "child address"
>> portion of each range will use the BAR number in the "flags" (first)
>> cell in the address.  This allows addresses within the endpoint to
>> be expressed relative to whatever address gets assigned to each BAR.
>>
>> Unfortunately, if a PCI endpoint device had a devicetree node set
>> up statically, its "ranges" property (if present) will be static,
>> and it cannot contain the addresses assigned to the endpoint's BARs
>> during enumeration.
> 
> It looks like this can update the DT "ranges" at the time of
> pci_bus_add_device(), but what about BARs assigned by
> pci_assign_unassigned_resources() and other later changes like ReBAR?

This is something maybe you can help me with.  I was quite a lot
for me just to track down why things weren't working for the
system we were using.  I don't really have knowledge about when
BARs have been assigned at different times than this, and if
they are, whether this issue would arise.  The code I wrote
makes this apply *only* to PCIe endpoints, and *only* if they
have a "pci-ep-bus" sub-node.

What I do know is that for the particular hardware we are working
with, the code I implemented runs and causes address mapping to
work correctly.  Previously it would simply skip doing anything
dynamic if the devicetree node was already found to exist on the
PCI device in of_pci_make_dev_node().

This is exactly the function that otherwise creates and applies
the new devicetree node for the Xilinx Alveo PCI card, and I'm
pretty sure for the Microchip LAN966x device.  Testing by
Andrea della Porta shows it works for the Raspberry Pi RP1,
and Alexander Stein now reports that it creates a working
ranges property for an FPGA atttached to an imx8mp.

I have no knowledge of whether similar actions should be taken
after pci_assign_unassigned_resources() is called, or for ReBAR
(something I'm not familiar with).  I could work on that, but
I am currently not up to speed on when those things happen.  I
also don't think I have hardware where I could test the result.

> Can we also update the subject lines of both these patches to say
> something about the purpose and/or what the benefit is?

Yes.  When I first figured all this out, I gave a lot of detail
because I wasn't sure how much was critical to convey.  It now
reads as pretty wordy even to me.  So yes, I'll do a new iteration
and will try to simplify both the subject lines and the descriptions.

					-Alex

>> This means that the "BAR number" based addressing scheme doesn't
>> work for PCI endpoints whose devicetree nodes are created statically.
>>
>> To remedy this, modify of_pci_make_dev_node() to dynamically create
>> a "ranges" property even if the device already has a devicetree
>> node--just as is done when the endpoint has none.  A few conditions:
>>    - A PCI bridge node's ranges property is never updated
>>    - If a PCI endpoint node defines a ranges property with a
>>      non-empty value (i.e., it's not just "ranges;"), that
>>      ranges property is preserved
>>
>> Otherwise a new ranges property is created using assigned addresses,
>> and it replaces (or adds) that property to the PCI endpoint node.
>>
>> As a result, "BAR number" addresses work correctly even when the
>> endpoint's devicetree node is created statically.  This has been
>> verified by Andrea della Porta (with both static and dynamic ranges
>> properties) on the Raspberry Pi 5 RP1.
>>
>> Tested-by: Andrea della Porta <andrea.porta@suse.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>>   drivers/pci/of.c          | 97 +++++++++++++++++++++++++++++++++++----
>>   drivers/pci/of_property.c |  2 +-
>>   drivers/pci/pci.h         |  1 +
>>   3 files changed, 91 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
>> index 5a040ed836744..fa9e9377c3eb9 100644
>> --- a/drivers/pci/of.c
>> +++ b/drivers/pci/of.c
>> @@ -17,6 +17,9 @@
>>   #include <linux/of_pci.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/pm_wakeirq.h>
>> +
>> +#include <asm/byteorder.h>
>> +
>>   #include "pci.h"
>>   
>>   #ifdef CONFIG_PCI
>> @@ -742,20 +745,98 @@ void of_pci_remove_node(struct pci_dev *pdev)
>>   	of_node_put(np);
>>   }
>>   
>> +/* Returns true if the ranges property was added or updated successfully */
>> +static bool of_pci_update_endpoint_node_ranges(struct pci_dev *pdev)
>> +{
>> +	struct device_node *np = pci_device_to_OF_node(pdev);
>> +	struct property *prop;
>> +	u32 *value;
>> +	u32 size;
>> +
>> +	prop = kzalloc_obj(*prop);
>> +	if (!prop)
>> +		return false;
>> +
>> +	value = of_pci_build_prop_ranges(pdev, &size);
>> +	if (!value) {
>> +		kfree(prop);
>> +		return false;
>> +	}
>> +
>> +	prop->name = "ranges";
>> +	prop->length = size * sizeof(u32);
>> +	prop->value = value;
>> +
>> +	/* The property value needs to be in big-endian byte order */
>> +	while (size--)
>> +		cpu_to_be32s(value++);
>> +
>> +	/* of_update_property() consumes the allocated property */
>> +	of_update_property(np, prop);
>> +
>> +	return true;
>> +}
>> +
>> +/*
>> + * Create a devicetree node for a PCI device.  If the device is a bridge
>> + * and it already has a devicetree node, there's nothing further to do.
>> + * If it is a bridge without an existing devicetree node, one is created
>> + * dynamically.
>> + *
>> + * This function can also be called (via PCI quirk) for a PCI endpoint
>> + * (function) that implements a PCI endpoint bus.  As with a PCI bridge,
>> + * if the endpoint has no existing devicetree node, one is created
>> + * dynamically.  The node will include a ranges property that maps
>> + * BAR-relative addresses in the child to the PCI address ranges
>> + * assigned to the PCI endpoint BARs.
>> + *
>> + * If an endpoint already has a devicetree node, and it includes a
>> + * "pci-ep-bus" sub-node, its ranges property must still be dynamically
>> + * populated so that it can take into account the BAR ranges assigned
>> + * during PCI enumeration.
>> + */
>>   void of_pci_make_dev_node(struct pci_dev *pdev)
>>   {
>> -	struct device_node *ppnode, *np = NULL;
>> +	struct device_node *np = pci_device_to_OF_node(pdev);
>> +	struct device *dev = &pdev->dev;
>> +	struct device_node *ppnode;
>> +	struct of_changeset *cset;
>>   	const char *pci_type;
>> -	struct of_changeset *cset;
>>   	const char *name;
>>   	int ret;
>>   
>> -	/*
>> -	 * If there is already a device tree node linked to this device,
>> -	 * return immediately.
>> -	 */
>> -	if (pci_device_to_OF_node(pdev))
>> +	/* See if the PCI device already has a devicetree node */
>> +	if (np) {
>> +		struct device_node *child;
>> +		unsigned int rlen = 0;
>> +
>> +		/* Nothing further needed for a bridge */
>> +		if (pci_is_bridge(pdev))
>> +			return;
>> +
>> +		/*
>> +		 * A ranges property is only needed if the endpoint's
>> +		 * devicetree node includes a "pci-ep-bus" sub-node.
>> +		 */
>> +		child = of_get_child_by_name(np, "pci-ep-bus");
>> +		if (!child)
>> +			return;
>> +		of_node_put(child);
>> +
>> +		/* If the ranges property is non-empty, just keep it.*/
>> +		if (of_get_property(np, "ranges", &rlen) && rlen)
>> +			return;
>> +
>> +		/*
>> +		 * Otherwise create a ranges property, defining an entry for
>> +		 * each BAR, and map BAR offsets to the PCI bus address based
>> +		 * on the BAR's assigned range.
>> +		 */
>> +		if (!of_pci_update_endpoint_node_ranges(pdev))
>> +			dev_err(dev, "failed to update ranges property\n");
>> +
>>   		return;
>> +	}
>>   
>>   	/* Check if there is device tree node for parent device */
>>   	if (!pdev->bus->self)
>> @@ -794,7 +875,7 @@ void of_pci_make_dev_node(struct pci_dev *pdev)
>>   
>>   	np->data = cset;
>>   
>> -	ret = device_add_of_node(&pdev->dev, np);
>> +	ret = device_add_of_node(dev, np);
>>   	if (ret)
>>   		goto out_revert_cset;
>>   
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index b202f45b3660b..44e169f4fbf4d 100644
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
>> @@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>    *
>>    * Caller is responsible for ensuring the returned pointer gets freed.
>>    */
>> -static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>> +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>>   {
>>   	bool bridge_device = pci_is_bridge(pdev);
>>   	struct of_pci_range_entry *entries;
>> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
>> index e93f602b9ca48..af21a46cfdb3c 100644
>> --- a/drivers/pci/pci.h
>> +++ b/drivers/pci/pci.h
>> @@ -1324,6 +1324,7 @@ struct of_changeset;
>>   #ifdef CONFIG_PCI_DYNAMIC_OF_NODES
>>   void of_pci_make_dev_node(struct pci_dev *pdev);
>>   void of_pci_remove_node(struct pci_dev *pdev);
>> +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count);
>>   int of_pci_add_properties(struct pci_dev *pdev, struct of_changeset *ocs,
>>   			  struct device_node *np);
>>   void of_pci_make_host_bridge_node(struct pci_host_bridge *bridge);
>> -- 
>> 2.53.0
>>

