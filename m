Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857294;
	b=VoXzMh6J4S+gAlL1GNDk3kkIMQRJEkNnaBq/Au4pTWzevAGIKYWtyjUbGFRpOQ5gygqx
	 LNsmXnuZhOGK5H9a8FcGSV9iFUI5tEDdAgyytkAC//AcuCdE7VbDZ59fB7x1LBYa+3L4h
	 WerPqYB2qTiWiRuqbQJwDnCSSfhmmI9Wh6gRJgK30gmhlEXQZFJRAoue2IywxosUXhfsR
	 kEeg5r9ipyZoxyM9q+uBVwAfbIE7/2UD/vTs4xyL7rDCh4oU1IW/4tcHRVrCKCzm9dGC6
	 EblBb/qrHJEH0C7xO+TRUO7H4OQSrND4QR8PeK9zJOvpb+MnJXP25w2VJQlr9xmtprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
	b=t6WgYBhEakdjuHKm2wIxU1AzD54DraFfI0XBDLEd3IB7bCO5s+mXvxsJFsM1fdCvqMbx
	 1a9GpVh7i7Rd8FaGX5tUEiwEr0KYI4wG0FuiwdtxpMYWY5cmWnbJBUzZyCxfcIfGwMTwg
	 cf9Qko17G16eSlwmBqBbZCTOAYeOiGPbNbjw2PfaBSW92sglsH9N9yiBBb8fMYLUXLgUV
	 3F8a58/3YfdlKJL+mipLTqe231mtit1KEPnazYZyNpc81O4LX1TisHUCGUSb7HQs3L810
	 qs/fOqx8FMVA77eohwXWy43nMhs+FkNMoN0ksClaeXzBRch52RIbixwD1qbhPewnGqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=aIcJObkE;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524AC606A329
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 23:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524AC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=aIcJObkE
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-48e9476e26aso590269fac.3
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 15:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796857293; x=1797462093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
        b=aIcJObkESU+ZIQyxINYryHBUM+ecIzrDUwDw786d2JbmwWxNx6s1XxsFnFJwwH3U+9
         A5tvUhPnh02WOoyXPWG3QYHLuEWE+BXg8MtTZXNnEj6w1WC8l95e1eCu1llkSpi4h7P/
         QJI1HnNtjYIgEmTs5NqEZHVC6BrrW5XHKktiRRVlKOswlQXGDyr5G9/4DIief0ujAweJ
         fJaTafVlQSEuq9XT8j4ywg6llbxDKsG7F+TsaNrA63841wS7csgGsrbQAf8/q46yERGb
         4EoqyvKvDyIhEyE0/KOYQyC1yoIAckvy/3Vebw4Cfr2sdel0I5S/EPkX6rUF4fZYVnjd
         +uXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857293; x=1797462093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2ogZr4f3mll2E6f9ZARu5sDqrWD2tRE+15zMF3kvBE=;
        b=yb7V8C3925MzoNUsiPV/aUUI3VYvIK8UuU1BmTxwQnZv8wf3C3B6SlHSfuCGp0WLlG
         rXR7wFOfNq6cG+4tcq8PwUt2Wl6BR0KLJ2bRePe0G3RVcOEuVogET3a1RwNfLoMHJ4uV
         3lA8lYs64pVaNVUC0d/UbeEOPOIoc0ABwTlVMXMuvmET+AhzlqrUA79KbS/BfLB48JE3
         NIXDOx7RT//d1o+kgjxNnHaOTQMhhLzqlLnds93YhHE4L8wAmYX9nINR48J90bw9axTF
         lk1mr1qRFQ9djvPT8MsEhOlwfhtKHyMnTA4Rmu1KzJYBXsxgTQzXNAI/FJ95+dh9VUst
         X/kA==
X-Gm-Message-State: AB4q+uHkcmssPdm1TnADwZyZFVtxgkmDVPYI8ovHPzUWklni42GfhiEh
	MZmCe3+0nXTvDBFxRsXUb5fx39zbRfIAMaYuRbXltI0NnGiUm4+gp/fHRaiF//BkUiM=
X-Gm-Gg: AZFdTZfPqvJFAuWrm3lPB2JZIuI+RUw5SDVj4mMwY20Jmd/lPZvhS3dEZAGwKRD3znW
	I2jMzAiQIc7F9WXjTf9tldnu5/HYt972EILCamnG2BVXl+6O0/pU1lySu00e52BCg8r7sTv8AdL
	a62WlpERITXDBsLSjJmVQftP48DVGTfXhJ4aHzqasPQOjdH+8ERcEUy5ONIF8O9XWSxTZPM934E
	K8vzdJS1tgm2EveapVv6v0+rgVlHlwsD+0A6addwid0VFiahZqFUQRNkZHGKE2f1EMKixuJz5RK
	B8k0fmIEeegaboFEoey+Z6sm66+ray85nJx6AGkHF8dS8fqAh1s+Eaxnv+ztH+JgVZuvmGOx5SR
	6sz3Ag69hEu98GFGNwHCBJn2uNAX4vMccDuY27lD2kaTeCPVmg5d4gC66nxhY502Yvg/2elzcZ6
	Q3BrIiVcV5WYagCgUY9+PtNZ2g1KAqAiPO/HAhXmhJx6wTV8nmHcU7652KwsivOlCXNqsXvxrq7
	gLXqhNa/UIdJwwVUxo30wEduN0K3qV4cMP1gKuqY6/k/2vwugb6kBj3e+6o4a7tgQac50N4jD/L
	QfhuZO8Vsbx7rYVw2Rd3R4IBphxCR7I=
X-Received: by 2002:a05:6870:b013:b0:4da:8fb9:1e75 with SMTP id 586e51a60fabf-4f514878981mr3489425fac.16.1796857293006;
        Wed, 09 Dec 2026 15:01:33 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm3091694fac.10.2026.12.09.15.01.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:01:32 -0800 (PST)
Message-ID: <57d03d0b-7518-4a74-87ef-4396758cb03d@riscstar.com>
Date: Wed, 9 Dec 2026 17:01:31 -0600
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
Subject: Re: [PATCH v5 2/2] PCI: of: update PCI function ranges dynamically
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
 <20261209191511.2042230-3-elder@riscstar.com>
 <sashiko-outbox-259508@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-259508@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:35 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] PCI: of: string literal in prop->name causes invalid kfree() on
>    dynamic node
> - [High] PCI: of: memory leak in of_pci_prop_ranges()
> - [Medium] PCI: of: dynamically updated ranges not reverted on remove,
>    stale on rescan
> - [Medium] PCI: of: non-empty ranges check skips TC9564 DTS and
>    conflicts with binding
> --
> 
> commit 652dc41bc1e4be43d8a43ee8c23e79ae8a77f3df
> Author: Alex Elder <elder@kernel.org>
> 
> PCI: of: update PCI function ranges dynamically
> 
> This commit updates of_pci_make_dev_node() so that a PCI endpoint with a
> pre-existing devicetree node and a "pci-ep-bus" child gets a dynamically
> generated ranges property when its ranges property is absent or empty.
> 
>> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
>> index 03181e472f77b..a21a41877f3b3 100644
>> --- a/drivers/pci/of.c
>> +++ b/drivers/pci/of.c
> 
> [ ... ]
> 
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
> 
> [ ... ]
> 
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
> 
> [Severity: High]
> Can assigning a string literal to prop->name cause an invalid kfree() when
> np is released?

Yes it looks like it.  I tried finding where the property structure
(and its name and value) got released after it was passed to
of_update_property() but was not successful.  Now I know.

I will set the name using kstrdup("ranges", GFP_KERNEL), and
will free the allocated property and value if that fails.

> of_update_property() links prop directly into np->properties without copying
> it.  If np has OF_DYNAMIC set, such as a node created by a devicetree overlay
> via of_overlay_fdt_apply() -> add_changeset_node() -> __of_node_dup(),
> teardown runs of_node_release() -> property_list_free() -> __of_prop_free(),
> which unconditionally passes prop->name to kfree().  Freeing the static
> .rodata string literal corrupts the slab allocator or crashes the kernel.
> 
> Mutating an OF_OVERLAY node outside its changeset also leaves an unexpected
> property reported by of_node_release().  Duplicating prop->name with
> kstrdup("ranges", GFP_KERNEL) or applying the update through an of_changeset
> avoids this.
> 
> [ ... ]
> 
>> +		/* If the ranges property is non-empty, just keep it.*/
>> +		if (of_get_property(np, "ranges", &rlen) && rlen)
>> +			return;
> 
> [Severity: Medium]
> Does skipping non-empty ranges properties leave the Toshiba TC9564
> placeholder ranges untouched and conflict with the pci-ep-bus binding?

The intent of this series was to operate only on an empty or missing
ranges property, so that one or more existing in-tree DTS files would
that specified ranges would be unaffected by this change.

However "pci-ep-bus.yaml" *does* say that minItems for the ranges
property is 1, which is problematic.  It looks like ranges might be
an optional property, however, in which case we can use a *missing*
ranges property to signal that one should be generated dynamically.

I'll have to discuss this with devicetree maintainers.

> In arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts, the TC9564 dev@0,0 and
> dev@0,1 nodes define non-empty placeholder ranges annotated as being updated
> dynamically, so rlen is non-zero and of_pci_make_dev_node() returns early
> without updating them to the enumerated BAR addresses.

The above is a correct statement.  However my intent was to update
that so that the ranges property was empty (or perhaps, removed).
I wasn't going to make that change until *this* series was accepted
though.

> In addition, Documentation/devicetree/bindings/pci/pci-ep-bus.yaml requires
> at least one item in ranges and
> Documentation/devicetree/bindings/misc/pci1179,0220.yaml lists ranges as
> required, so neither an absent nor an empty "ranges;" property is currently
> valid under the schema.

I will need to update the example in "pci1179,0220.yaml" at least,
in the same update as mentioned above (for the same reason).

At that time I'll make the ranges property not required.

At this time, no real hardware uses this code yet, so I think
there's still time to tweak these bindings.

> 
>> +
>> +		/*
>> +		 * Otherwise create a ranges property, defining an entry for
>> +		 * each BAR, and map BAR offsets to the PCI bus address based
>> +		 * on the BAR's assigned range.
>> +		 */
>> +		if (!of_pci_update_endpoint_node_ranges(pdev))
>> +			dev_err(dev, "failed to update ranges property\n");
> 
> [Severity: Medium]
> Will this leave stale BAR mappings in ranges across a PCI device remove and
> rescan?

I honestly hadn't considered this case.

I will look at this a little more closely and will report back
with a plan of how to address it.

> When the device is removed, pci_stop_dev() calls of_pci_remove_node(), which
> returns early for static (non-OF_DYNAMIC) devicetree nodes without reverting
> the ranges property installed by of_update_property().  On a subsequent
> rescan or hot-replug, of_pci_make_dev_node() sees a non-zero rlen and keeps
> the old BAR addresses, so pci-ep-bus child devices can translate MMIO to
> unmapped or reassigned address space.
> 
> Recording the update in a reversible of_changeset and reverting it in
> of_pci_remove_node() would avoid preserving stale ranges across rescans.
> 
> [ ... ]
> 
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index b6495e41d6684..56ed4daf97bb0 100644
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
>> @@ -122,7 +122,7 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>    *
>>    * Caller is responsible for ensuring the returned pointer gets freed.
>>    */
>> -static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>> +u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>>   {
> 
> [Severity: High]
> Does of_pci_prop_ranges() leak the buffer returned by
> of_pci_build_prop_ranges()?

This is a duplicate of what was reported on patch 1 of this series.

					-Alex

> In commit "PCI: of: create a helper for building a ranges property" earlier
> in this series, of_pci_prop_ranges() returns without freeing value:
> 
> drivers/pci/of_property.c:of_pci_prop_ranges() {
> 	...
> 	value = of_pci_build_prop_ranges(pdev, &count);
> 	if (!value)
> 		return -ENOMEM;
> 
> 	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
> }
> 
> of_changeset_add_prop_u32_array() copies array into its own temporary buffer
> and never frees the caller's pointer, so the ranges allocation is leaked on
> every dynamic PCI devicetree node creation.
> 

