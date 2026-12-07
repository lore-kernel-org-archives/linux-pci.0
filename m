Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677016;
	b=4FpQCCPvw+vgNQ2g+DKyvYFZJg0yScctRGQrfAsU1HBcbOGUjHJp2u/9ohs2C1OGkgL4
	 8eFzpiErCBfSsKWPQDsNw4AXXyA6AepMz79iIeUchKpiU+bcCrbuqqCXneVRFPkBL+FMW
	 rukhFaesAi8/uTB1lwvJIq97FST5CwAdP5eOuGopnJEhL6PUJM4WnF+PrJbkk9VdSJgv+
	 EbjWhQipJR3gQaC+mpDKr49gXewT3ezke/LBC816IGMN+w5RrBOD5AuYlXQDMPXG3XjMT
	 9lLJJKGOKW+9wrtiwL8iF4mraQ2DJ6CX47p3DG8L7NZzDQ8CSzgVUQXP/wWgnZNz81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TOnMpcuYQTMCCQEsiDLcAxVrCvi52RjgosDe0t0KiQ0=;
	b=AjZjb6oxCLD2Ev0SR6VjmoRo0M9+YZ8ths3vNbggHHPHpx+MP3Rrq/5nflXNpjEQLmJE
	 14Pz8hRlpp0Lj9S/+GbpNm+Ann4FZLVuCnskVrqOgc8BRy0KKMIWrMd3O3VIdls/Q27Gn
	 HzND77B9/HfLXtATglTiWqbewgnm1Qj7JZS4sttGCbCL36MiRvlxMjnjAhAzn7MQG8dVF
	 Zx9CND99jxPOd6tuqRutlmTwssUvlIma4oofnP31R3DxsYK0QHzUqFzqINf9C992Xkr5h
	 SXdmJIJ+CLH6N6vKVqpx4t+ItCHhH5ePhh81v+0LiiftFUli//jZ3GdMJfl3Qh59A3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=UZZ3wkWU;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1115F606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 20:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1115F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=UZZ3wkWU
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-70b875f6f1fso3296346eaf.2
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 12:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796677015; x=1797281815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TOnMpcuYQTMCCQEsiDLcAxVrCvi52RjgosDe0t0KiQ0=;
        b=UZZ3wkWUSPEKTC8XAd2KL9iVuS4mdTudv4EVzvUX8x51j6cvhTE6bG/ESrspNBKkDF
         9gdnF8siUE9d+SIb1ZnnyRtBct7m4Tb3lzKg5C1MEU3UEZz30Dn9a3e6NBpRrqE3RCWV
         MwSVD+V+pFu35qlXK/DTpkreZzLOxzXZ9T9wmmceDuFmhxOntgX2EC30D9lhOCqJYCpM
         NRLj1g4qqYIQaYWOB2v/jUIYwPVSHZpFeRX9G041StE2pPsUuTdcXTKlCsPs72VHBCJg
         eyDmgPPMLOtOol9ChUJSBFoe46RZ2ONAZdyHkXsyv71TLEC9CAZD/p15iq5xqEvTSZz3
         frqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677015; x=1797281815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TOnMpcuYQTMCCQEsiDLcAxVrCvi52RjgosDe0t0KiQ0=;
        b=QqE/WWCcejQQWQYmeo5D8aeO5NLdQZyw27X9NXM7y6pCRV+gluEHYAl0RzKLOYaqNu
         RdKAJUZfIg9TCGQULhNcBN4lTdtKQxxuKKC6/5gdTnLOCvenvjTKP/2FGPTkwKRCjeuN
         KC0/bqiowGccxLrY4+9EFi2plgFXu4Ej18rGpyxoGnathSFjQ50m3/6kXCUIYTGMfgXe
         kB9zadigahGhC4COXtG8XRI63dHONX3nQZ96+r3bftvHoa0Ty36TO92fUKHQrwPtISIF
         Z6lhZ5rmc0uCnmd0afPXEeMPGVn1xmFc7AMt/3zjLq0VqYz49W8SgjF18RsstCZ/qGPH
         TiNQ==
X-Forwarded-Encrypted: i=1; AL+hErHFhBM5x/5LJUzfgLcICvmNwb40yUx/6LpuCRPw2xzpHGNJ2r8A6L9uz7BVMZBrmrmPvam0UcowKms=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YkgHkR8n7G4aTFEp+4LpffD6vQIZp5nF5ASRnEWPPlv6eX3Gk
	VYulir2keRwQ6FWXVMd/AHhmzg0RVCxs8AR1XTOx4qyjiBa+SpwPiHWb1LaUcxS5l9c=
X-Gm-Gg: AZFdTZcks/hFdFWoebfRw0mNylF1FM181dlYymEvT7yLg3zzatW9W+9oVN47WN3Sp5T
	JIvj92nrb6ZJtIgkAIrRIJgkL1s6EIeoEOt3G+KinRkRQnbPVST4pocu56UVD7efcZJo1OeuXHE
	4sYTN2sS7M3a3ruDMoKl2E59g5Icqam7Wf4czMXo3JkMg91Ev0x1DfzuGG6+OMVIPk8C9GRSL25
	2Um+JaPx9giliR5vhEob0o+59ehI/Bw8EfTe3Xq309SsKC0rpqxsp47a0PwpgmROS0l1c1v/uI0
	mM5FSxuqOUvUknCvX+tSBpX/3wuCChduYTw8Dk6hqamPKBq3V+YorxVeQff4vfMnyvOI0yZrf+G
	JGuA/cxqlXhdAjUQ+GcFI8439EcyZ/35gdvSy0xsbanXU/ed7gZ+/6mINVFXHslJQF8Y7fahpPh
	GoCEBe4FERmpKJ871LENkKmDkRMB5LXk+uRZHPkLkiojQYErKZmRPx7VMsepzTIMTMrEbOe2SM+
	ubUU8FBEYAiMgidV9SizdBtNWVhK+z3CmoGY2gBIVSK/SNmTakXtKqefvNqgRTNRNZLP+FbuSAo
	VlnU2olK3/tfxg0C4E+3ooYR7UbZi+s=
X-Received: by 2002:a05:6820:c60d:20b0:71a:ef8b:4765 with SMTP id 006d021491bc7-71bf2067ab8mr6079607eaf.47.1796677014986;
        Mon, 07 Dec 2026 12:56:54 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3d5easm8086268fac.1.2026.12.07.12.56.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:56:54 -0800 (PST)
Message-ID: <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
Date: Mon, 7 Dec 2026 14:56:53 -0600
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
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: bhelgaas@google.com, robh@google.com, krzk+dt@kernel.org,
 conor+dt@kernel.org, daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Andrea della Porta <andrea.porta@suse.com>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179665171109.82809.12982423677725704055.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 7:55 AM, Manivannan Sadhasivam wrote:
> On 2026-11-05 15:24 -0600, Alex Elder wrote:
>> Move the bulk of what happens inside of_pci_prop_ranges() into
>> a helper function that builds up the value to be passed to
>> of_changeset_add_prop_u32_array().
>>
>> This helper will be used in the next commit to build the ranges
>> property for a statically-defined PCI endpoint devicetree node
>> when it has a "pci-ep-bus" sub-node.
>>
>> Tested-by: Andrea della Porta <andrea.porta@suse.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>>   drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
>>   1 file changed, 83 insertions(+), 43 deletions(-)
>>
>> diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
>> index 702675672fbc5..b202f45b3660b 100644
>> --- a/drivers/pci/of_property.c
>> +++ b/drivers/pci/of_property.c
>> @@ -8,6 +8,10 @@
>>   #include <linux/of_irq.h>
>>   #include <linux/bitfield.h>
>>   #include <linux/bits.h>
>> +#include <linux/ioport.h>
>> +#include <linux/slab.h>
>> +#include <linux/wordpart.h>
>> +
>>   #include "pci.h"
>>   
>>   #define OF_PCI_ADDRESS_CELLS		3
>> @@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
>>   					       ARRAY_SIZE(bus_range));
>>   }
>>   
>> -static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
>> -			      struct device_node *np)
>> +/*
>> + * Build a "ranges" property value that defines the mapping between
>> + * child and parent PCI address space for each of the given PCI
>> + * device's resources.
>> + *
>> + * Returns a dynamically allocated array of u32 devicetree cells, or
>> + * a null pointer if allocation fails.  The cell array is built as a
>> + * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
>> + * byte order.  It is suitable for use as the value of a PCI device
>> + * node "ranges" property passed to of_changeset_add_prop_u32_array().
>> + * The total number of cells in the array is returned in *count.
>> + *
>> + * Caller is responsible for ensuring the returned pointer gets freed.
>> + */
>> +static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
>>   {
>> -	struct of_pci_range_entry *rp;
>> +	bool bridge_device = pci_is_bridge(pdev);
>> +	struct of_pci_range_entry *entries;
>> +	struct of_pci_range_entry *ep;
>> +	u32 resource_count = 0;
>>   	struct resource *res;
>> -	int i, j, ret;
>>   	u32 flags, num;
>> -	u64 val64;
>> +	u32 first;
>> +	u32 i;
>>   
>> -	if (pci_is_bridge(pdev)) {
>> +	if (bridge_device) {
>> +		first = PCI_BRIDGE_RESOURCES;
>>   		num = PCI_BRIDGE_RESOURCE_NUM;
>> -		res = &pdev->resource[PCI_BRIDGE_RESOURCES];
>>   	} else {
>> +		first = PCI_STD_RESOURCES;
>>   		num = PCI_STD_NUM_BARS;
>> -		res = &pdev->resource[PCI_STD_RESOURCES];
>>   	}
>>   
>> -	rp = kzalloc_objs(*rp, num);
>> -	if (!rp)
>> +	/* First count how many resources will get a range property */
>> +	res = pci_resource_n(pdev, first);
>> +	for (i = 0; i < num; i++, res++)
>> +		if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
>> +			resource_count++;
>> +
>> +	entries = kzalloc_objs(*entries, resource_count);
>> +	if (!entries)
>> +		return NULL;
>> +
>> +	ep = entries;
>> +	res = pci_resource_n(pdev, first);
>> +	for (i = 0; i < num; i++, res++) {
>> +		u64 size = resource_size(res);
>> +
>> +		if (!size || of_pci_get_addr_flags(res, &flags))
>> +			continue;
>> +
>> +		/* Record the size in the range entry */
>> +		ep->size[0] = upper_32_bits(size);
>> +		ep->size[1] = lower_32_bits(size);
>> +
>> +		/* Record the parent bus address from the resource */
>> +		of_pci_set_address(pdev, ep->parent_addr,
>> +				   pci_bus_address(pdev, first + i),
>> +				   flags, false);
>> +
>> +		/*
>> +		 * For a bridge device, the child address matches the
>> +		 * parent address (including its flags cell).  For an
>> +		 * endpoint device, the (flags) cell contains the BAR
>> +		 * number, and the two address cells are zero.
>> +		 */
> 
> The encoding of the 'ranges' property for an Endpoint node is not properly
> documented anywhere. Even in the pci-ep-bus.yaml binding, only the constraints
> of the property is documented, but not the actual encoding. So the driver is the
> only place where this property gets a proper definition, which is wrong. This is
> present even before this series, but since this series touches the same code and
> tries to extend it, it is the high time the property gets a proper
> documentation.

I agree with you.  The 3-cell "BAR addresses" are clearly different
from 3-cell PCI addresses, and I think it might have been helpful
to have had that better documented before I began.

So I will take a shot at documenting this address type (and
the use of a PCI function's BAR number in its first cell) in
"pci-ep-bus.yaml".

Is there anywhere else you think it should go?  I haven't really
reviewed this code for a month or so, but if it seems like the
code is lacking a good description of the format I'll try to
improve that as well.

> Please update the 'ranges' property definition in pci-ep-bus.yaml to properly
> define the encoding. Especially, how cell 0 should be defined and cells 1/2
> should be zero.

I'm not sure the last two of three cells is required to be 0x0.
It makes sense to do that, but it seems to me *someone* might
have a reason to use a different BAR-relative offset.

(Maybe I'm missing something though--please correct me if that's
wrong.)

> Nit: While respinning the series, please fix double spaces after full stop in
> comments.

These are very old habits and I doubt they'll ever change for me.
But it's no big deal and I'll do what you ask.

					-Alex

> - Mani

