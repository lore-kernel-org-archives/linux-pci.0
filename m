Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676112;
	b=vKFNXjn9x8wgO21qlXtdUAi+INML2o5nQt1XEwCkVUe9WQB827dX6RPBXErIb1tTC4T9
	 FR9+k/PDlOCEr86kd3Us4MNyuxkeqXqlM8kEavLmPntl/nVHo8YMIsbgEXh6FRE/0tmGo
	 YeAa9lb/ezD7zR0bg9OSsEpBTlcUbIwxa68ZishEtxGAh+yy9+iLYKvXutdzMenYhpk/h
	 7eEk00dwdx70R2F2heT4nnz3qWlxKICHhWRv7vmXhtwQRgztilzbbDUHMPJCM+EEIoJri
	 MhM8xJ59QpE1ZY6zT9z2c/oADGbiKvtsjG4XNo2B7VONAyx5VISHa8zyVzkIk3f2IFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=uStWzT/GlTsNu7WfXuweSMCxHdQlKwDkyv9vgcBlLh8=;
	b=oabemtGxcZ3Q3XhHyp/02r1Vii7QidDTJEoLpqCgqIdH0+HPfriR+lsF7aN/5TPs69rg
	 6Lv9DK/cKJM1eFpyKd6MjtBPSc741gwiTNFYWSopFaJSq+lXPcVJh2qXCbNT8wIwkY1bH
	 OGhwAFedBr4TMEBaqR2+Mud+OtXtnck6vjFcu2ApHrOSRVJrhybMKXWU3e/Hzh3NBgxhp
	 Nq2zSA1yobmehofZyA4Qh3YoGa2nF5M2StN9hS+TcdGTttQn3AnNM8Bep+/dRxsGCbwrX
	 UScLnH2eKXzFoA+tVN6IEftfWoTGBoyrGUkeoOj0+lpas7i4/j+0g+t+m1x47HVu06w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqG37t2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E30606A69A;
	Mon,  7 Dec 2026 20:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqG37t2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D5A1F0093B;
	Mon,  7 Dec 2026 20:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676111;
	bh=uStWzT/GlTsNu7WfXuweSMCxHdQlKwDkyv9vgcBlLh8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=CqG37t2juj/5zKqfs0cEyKHmA/7nlPitCaE7NJ5q/2xgJIrKRRCFA7ahLhphYEYYV
	 Y6+M4Ru+HvWs3XNDf2nlCmM0nClt2sqB4d4R7x0Ke24rZE5qrGJj+fFwX08bV23xmH
	 si643evJhZlyMhPxjnxWWw7rFh4uUDJFOj+i9JHv9m9koJjcn70I2JBnyKk8N8vryI
	 Q4IBAjk64bh9+Ggls3PBJ99K9Rg7HsVi+X7Om44LLUgjSmHygBIcHxX7O6q2Y+owCW
	 EcwvEUFDCi3DStiJsNIB7Pw6SCXWwqVqRmNTeUUci+/tzvcpH1okDRfAJjAqjsPm2E
	 X0CFwj2MGsXYg==
From: Thomas Gleixner <tglx@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
Subject: Re: PCI/MSI: Enforce power of two allocations for MSI
In-Reply-To: <sashiko-outbox-254475@kernel.org>
References: <CAFg7d9becn9_=ZzNwQ7bSBBNid28t_RnofL-Vb1cZVHVHxS9fw@mail.gmail.com>
 <20261013160612.GA1522005@bhelgaas>
 <CAFg7d9a2p2jtGyThS1M=2ZFDX0y5rpSK3H34ZuTz09R5r_ff0A@mail.gmail.com>
 <87h5i3xael.ffs@fw13> <87fqxbwla2.ffs@fw13>
 <CAFg7d9bXZEy78HqxyJ9J103FvRZLQ_jyDWUimDrHfEAQtNWDfw@mail.gmail.com>
 <87qzg2r6vg.ffs@fw13>
 <CAFg7d9bGPzqJ94rAaWMG+ianvWiWyrDRkQyJP9O-TAMwKKqpBw@mail.gmail.com>
 <87jylrnu2x.ffs@fw13> <87wlpljfcw.ffs@fw13>
 <sashiko-outbox-254475@kernel.org>
Date: Mon, 07 Dec 2026 21:41:48 +0100
Message-ID: <87qzfskelv.ffs@fw13>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Dec 07 2026 at 16:29, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] genirq/msi: slab OOB read and is_managed corruption in
>   msi_alloc_desc()
> - [Medium] genirq/msi: unguarded irq_default_affinity breaks !CONFIG_SMP
>   builds
> --
>
> commit fab289efaf5353f15832b53f6dd97af91cbec77e
> Author: Thomas Gleixner <tglx@kernel.org>
>
> PCI/MSI: Enforce power of two allocations for MSI
>
> This commit rounds multi-MSI vector allocations up to a power of two in
> struct msi_desc, over-allocates the affinity array to match, and frees MSI
> vectors in bulk in irq_domain_free_irqs_hierarchy().
>
>> diff --git a/kernel/irq/msi.c b/kernel/irq/msi.c
>> index e1d85035dbc83..5d3574f9008ac 100644
>> --- a/kernel/irq/msi.c
>> +++ b/kernel/irq/msi.c
>> @@ -83,12 +83,24 @@ static struct msi_desc *msi_alloc_desc(struct device *dev, int nvec,
>>  
>>  	desc->dev = dev;
>>  	desc->nvec_used = nvec;
>> +
>> +	/* PCI Multi-MSI allocations must be power of two aligned */
>> +	desc->nvec_alloc = roundup_pow_of_two(nvec);
>> +
>>  	if (affinity) {
>> -		desc->affinity = kmemdup_array(affinity, nvec, sizeof(*desc->affinity), GFP_KERNEL);
>> +		/*
>> +		 * Over-allocate and set the affinity of the unused vectors to
>> +		 * default. The caller initialized @affinity for @nvec, but
>> +		 * interrupt descriptor allocation requires @desc::nvec_alloc size.
>> +		 */
>> +		desc->affinity = kcalloc(desc->nvec_alloc, sizeof(*desc->affinity), GFP_KERNEL);
>>  		if (!desc->affinity) {
>>  			kfree(desc);
>>  			return NULL;
>>  		}
>> +		memcpy(desc->affinity, affinity, desc->nvec_alloc * sizeof(*desc->affinity));
>
> [Severity: High]
> Does this memcpy() read past the end of the caller's affinity array when
> nvec is not a power of two?

I'm an idiot. This should be obviously desc->nvec as the comment above says.

> msi_capability_init() allocates affinity for nvec elements via
> irq_create_affinity_masks(), so copying desc->nvec_alloc elements causes
> a slab out-of-bounds read.
>
> Because the loop below only overwrites .mask, the out-of-bounds bytes
> also clobber the zeroed is_managed bitfield on the extra entries, which
> alloc_descs() then reads to set managed IRQ flags on unused vectors.
> Copying nvec * sizeof(*desc->affinity) bytes would avoid both issues.
>
>> +		for (unsigned int i = nvec; i < desc->nvec_alloc; i++)
>> +			cpumask_copy(&desc->affinity[i].mask, irq_default_affinity);
>
> [Severity: Medium]
> Will referencing irq_default_affinity here break !CONFIG_SMP builds?
>
> irq_default_affinity is only declared and defined under CONFIG_SMP, while
> kernel/irq/msi.c is compiled whenever CONFIG_GENERIC_MSI_IRQ is enabled
> regardless of SMP.

Good point.
