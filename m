Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832371;
	b=FmQ+UdKnH1CQdPyBTHRFWL3H/l2sDKFdyaCZyN5yTCGnO3Ys3GhEnFXUV+7ba13ObfTD
	 pv8sQM1XOr9K3sTpY01kprShijPHxTy987No2p7Ui3VCcZ2zB2B2PHj0Wi+SOmpMX8hon
	 DkKqBTVtPaz5k86qPGHee+uxPPufaRQvdBsGCy9Puo5UZr3vcqOI8VJidZAoN9LM+GoUV
	 gBsnTFqzHF1q2JT4iVAg7ZqaSXepXsmemheoosESGTuebLWSQqnjxqDDzVc+jgryVVkIU
	 IAKLgtWXhC8ReBhzLnQOJtMskyBoUQ3YlYhAYQbUnPQesltvXtcuBr3NvYrQq0q8oAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZJsJF5v5vIM3uodMPNJp843rix0pMPBqDtK/zO+E1m0=;
	b=AQks/GFnc6YFaJLT0UWmR9EH8eu1aQG48PdV/BxSEJHmIrp6bHkQfFlF1D1c6EeT5CZZ
	 y9/DOKfUZ3JBbaH9PVwXjsI/ttZ/T24b9pg8/x7vKciN8DmBF2Gr5T4FOT7PR1INLIG6W
	 WcZoigfDbNRaSbCYrg6gA+ML0gj6OgsUHJQPPCLqEkXe689IUr2cZjMSfkFfsh6xdJssr
	 eQCCmuAXde+Wd0c9j6V2M39lC9YP0q1c5B46TzXB0i9F97kRzjMUwB7TvW3LgaILBhyX7
	 N9vTMKUWxuCaZBVaklIZ7K8IdJxcoL7t1CBrN4/vyZuQ+YpJ6ZPNN+45ohqRIIjRFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7T+B8ENr;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CA2606A6A4
	for <linux-pci@vger.kernel.org>; Wed,  9 Dec 2026 16:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06CA2606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7T+B8ENr
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4bd734cf350so617136fac.1
        for <linux-pci@vger.kernel.org>; Wed, 09 Dec 2026 08:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796832370; x=1797437170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJsJF5v5vIM3uodMPNJp843rix0pMPBqDtK/zO+E1m0=;
        b=7T+B8ENraY8NaAnTafoweEPQDKRYlBPScuBRJ0F5v9i+EoqQTZ1E+9vsn3om7ijgNl
         FdONhEdebIZ3sILsn00DfsEEeWFx/D6BO/ZEAoPQ1WACjo5QzVZtVMEntiChHFEz3Atn
         2/OpslMa+K+0P7No0kSNkiWmEhD+qeJ19LOm6tBABfkKqZtDDUZzNxdKTkdBBDjbN1qx
         xtTCUEx325FpKdaau7vTKfsffLG2XfTTrAq2t966/05B3P63v4MC+78Y0TASwS0iPu2e
         +Fw/4OXwgspMJ3o2VGNJEFEJrvsTl2G6qD1A2S1WMg7Xq6Fsgd97xVbRPj4YGYlzDN7W
         KJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832370; x=1797437170;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJsJF5v5vIM3uodMPNJp843rix0pMPBqDtK/zO+E1m0=;
        b=XOtjlQnnF3gNlhPv4//CAqd1wdj/FNIBBmZ11eujvNymmxcYQ0wnPGRFcJr0TNzIte
         9Ak/0aTJiwCH4K6RisvEsTXZ2Ps4BSBDIhUg/8bdR+XHPwJlUQ3+bXtjXJBu4ySYYxij
         Pdh1WrwTnlWrG5OJEFyQ0X+OmmeZkAKWYRayU+Ycg4jkbB3u5xi/D2eKrXlZ+9/60fGP
         O2m3VMV8s6PykUnWbGK1f4mcenUKbpXUmMWOlC3pZIokFUqb4LVP1cFAI1n3CLC3oUFy
         JbsPuiKPMDxAUJeVYb3eoSSxbcPNjtMkUbB9Rm9Y6B1T++0XrKvrGb9NRtnAftdwMFFJ
         J/og==
X-Forwarded-Encrypted: i=1; AL+hErHEi6HnT7mtgSS2syvzdtEz0D1SY7wpbxPjnLrXjk5FzWVllBu3SP1eYhFju7Ytgi/QeAOlxMBw0DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUMFeG5Q/sFrd5q00zaY28ybMfJpjEoq0J+yYXrid7n0S2sKK9
	6IZlcZHA3btc0WjlzqPdYANdCQj5twoXWwWSmDdBP64tR+q50LTM7hBSF72Kx9u1aB8shwnG3ld
	PwmyU1z0=
X-Gm-Gg: AZFdTZd/TTJBytW5JEkspIDz2WEEfk5tPtNH5JP9umepj0oXMy0t4iPhfTz9PM8eQOY
	qvi93gpHgPrXvZxUoUXauP3EH+E7WKbx/7xdP1MMrH5hSingQa3D9gZJGoPonGiosCw+Gx3Dd87
	8XDF7+vJVhZa+tbxRyKVKTZwDBQMRPjduUeEwXWn2/AQpWxcdJzZoh2tX9nmcCR8/Yw3LEKEWFG
	eljd0H3mGbpRS5mjwYjvHcTjkLugdJ8SsOvwRcX9yjI5U1g/spUfTMnuM0+NJU4wdOVGAFbJwcY
	vXBUDQfQRDGnxS+nHNwuXGjM+laCS4xVKwwaQoPqos+i0yD7M/5Y8Mtqjz6ItzqGJztgizHW7HE
	o4xhnBMa3Uq7smfdyXe3jgNVks/DTeB8Whjy9XZ8D16CeSm7CKJWqDvc5hQRUgeSggER2SqSYKL
	BDZzfVARyQALdGDvQbYA0xZNpw1WqaFNpoYVsDIASF/hLIIzmtuJTBRimCAhBQJtdDoV/v04Y5Z
	eq12xZ+zI6gGsfFXk6Aajb8A0NYNQkO5uTpQXX+eZEd35mFnA5YXR6BAlh1OPRauIND9izg4iSX
	hCM1yQFNgvlvzJYD4Gfpy1z6iNzQD0o=
X-Received: by 2002:a05:6870:c6a4:b0:4a9:5d97:bd9f with SMTP id 586e51a60fabf-4f514a6ec9amr2079305fac.43.1796832369734;
        Wed, 09 Dec 2026 08:06:09 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4bfa7a01esm2308023fac.5.2026.12.09.08.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:06:09 -0800 (PST)
Message-ID: <73a5a2e7-d772-4401-a2cf-479d8624c6b8@riscstar.com>
Date: Wed, 9 Dec 2026 10:06:08 -0600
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
To: Rob Herring <robh@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: bhelgaas@google.com, krzk+dt@kernel.org, conor+dt@kernel.org,
 daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Andrea della Porta <andrea.porta@suse.com>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4>
 <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
 <axeNsj2UpTgSCjji@debian>
 <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/8/26 9:40 AM, Rob Herring wrote:
> On Mon, Dec 7, 2026 at 11:04 PM Manivannan Sadhasivam <mani@kernel.org> wrote:
>>
>> On Mon, Dec 07, 2026 at 04:19:04PM -0600, Rob Herring wrote:
>>> On Mon, Dec 7, 2026 at 2:57 PM Alex Elder <elder@riscstar.com> wrote:
>>>>
>>>> On 12/7/26 7:55 AM, Manivannan Sadhasivam wrote:
>>>>> On 2026-11-05 15:24 -0600, Alex Elder wrote:
>>>>>> Move the bulk of what happens inside of_pci_prop_ranges() into
>>>>>> a helper function that builds up the value to be passed to
>>>>>> of_changeset_add_prop_u32_array().
>>>>>>

. . .

>>>>> The encoding of the 'ranges' property for an Endpoint node is not properly
>>>>> documented anywhere. Even in the pci-ep-bus.yaml binding, only the constraints
>>>>> of the property is documented, but not the actual encoding. So the driver is the
>>>>> only place where this property gets a proper definition, which is wrong. This is
>>>>> present even before this series, but since this series touches the same code and
>>>>> tries to extend it, it is the high time the property gets a proper
>>>>> documentation.
>>>>
>>>> I agree with you.  The 3-cell "BAR addresses" are clearly different
>>>> from 3-cell PCI addresses, and I think it might have been helpful
>>>> to have had that better documented before I began.
>>>>
>>>> So I will take a shot at documenting this address type (and
>>>> the use of a PCI function's BAR number in its first cell) in
>>>> "pci-ep-bus.yaml".
>>>>
>>>> Is there anywhere else you think it should go?  I haven't really
>>>> reviewed this code for a month or so, but if it seems like the
>>>> code is lacking a good description of the format I'll try to
>>>> improve that as well.
>>>>
>>>>> Please update the 'ranges' property definition in pci-ep-bus.yaml to properly
>>>>> define the encoding. Especially, how cell 0 should be defined and cells 1/2
>>>>> should be zero.
>>>>
>>>> I'm not sure the last two of three cells is required to be 0x0.
>>>> It makes sense to do that, but it seems to me *someone* might
>>>> have a reason to use a different BAR-relative offset.
>>>>
>>>> (Maybe I'm missing something though--please correct me if that's
>>>> wrong.)
>>>
>>> I suppose we could also have more than 1 region defined within 1 BAR.
>>> I would tend to define that it is 0s though and we can relax it if
>>> someone needs that.
>>>
>>> But wait! We do document that the cells are 0 already:
>>>
>>>    ranges:
>>>      minItems: 1
>>>      maxItems: 6
>>>      items:
>>>        maxItems: 8
>>>        additionalItems: true
>>>        items:
>>>          - maximum: 5  # The BAR number
>>>          - const: 0
>>>          - const: 0
>>>
>>> The schema defines the encoding constraints which is better than any
>>> freeform text. So what is the ask here?

Quick summary:
- I think Mani is right, there is room for improvement in how
   pci-ep-bus and devicetree "BAR addresses" are described
- But for now I'd like to deal with that in a future patch


What "pci-ep-bus.yaml" documents is properties within
a PCI *endpoint* node that are added to support a
pci-ep-bus sub-node.  Despite the YAML code describing
the constraints (and a comment that says "The BAR number"),
a sentence in the description that mentions that the
first cell in one of these addresses is a BAR number
might help.  Just giving this type of address a proper
name would make it easier to talk about them.


There are two ranges properties that matter, and maybe
that could be explained better too (somehow--but I'm
not sure where).

The first ranges property is in the PCI function node
itself.  That needs to be updated dynamically (which is
what this series does).  Once it's dynamically updated,
it will contain one ranges value for each of the PCI
endpoint's BARs.

In the TC9564 case:

     #address-cells = <3>;
     #size-cells = <2>;
     ranges = <0x0 0x0 0x0  0x83050000 0x0 0x0      0x0 0x4000>,
              <0x2 0x0 0x0  0x83050000 0x0 0x4000   0x0 0x80000>,
              <0x4 0x0 0x0  0x83050000 0x0 0x84000  0x0 0x200000>;

In each ranges value, the first cell of the initial 3-cell
group is the BAR number, as defined in "pci-ep-bus.yaml".
(I agree the address portion is fine being 0x0.  I see no
reason to define multiple ranges for a single BAR.)


The second ranges property is within the pci-ep-bus sub-node.
It works together with the PCI function's ranges property to
define the pci-ep-bus address space.  It might not be strictly
necessary, but an example could demonstrate how the two work
together.

A single pci-ep-bus can represent just one BAR.  But it can
also represent more than one, and in that case the BAR spaces
should be mapped into distinct local bus ranges.  I *think*
the ranges property defined within a pci-ep-bus node that
supports all three PCI function BARs on the TC9564 might
look something like this:

     #address-cells = <1>;
     #size-cells = <1>;
     ranges = <0x0      0x0 0x0 0x0  0x4000>,
              <0x4000   0x2 0x0 0x0  0x80000>,
              <0x84000  0x4 0x0 0x0  0x200000>;

That is, each BAR's space gets mapped to a distinct region
within the pci-ep-bus (child) address range.


The easiest thing to do right now is to just ignore Mani's
suggestion.  In the interest of getting this series accepted,
that's what I'd like to do.

I can be responsible for updating "pci-ep-bus.yaml", or
(possibly better) creating a different document somewhere
to help explain how this stuff works.  This would include
mentioning the dynamic PCI endpoint ranges property, as
well as providing an example of how the pieces fit together.

					-Alex

PS  As an aside, I think the @[0-5] should be dropped
     in the pci-ep-bus node name for a bus that supports
     multiple BARs.)

>> Maybe it is just me. Before reviewing this series, I went through the PCI Bus
>> Binding spec and found the comprehensive documentation for the 'ranges'
>> property for bridges and then I looked into the pci-ep-bus.yaml and saw only
>> constraints. So I went with the assumption that each property should have the
>> freeform wording documentation apart from the constraints for human
>> interpretation.
>>
>> But if you feel it is not necessary, then my above comment can be ignored.
> 
> Well, PCI bus is a bit more complicated with all the fields in the 1st
> cell. It's fine if you want to add some descriptions, just don't
> repeat everything that's a constraint already.
> 
> Rob

