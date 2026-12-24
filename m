Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087956;
	b=y2aeGCnsgKYK4NKJNX7LDJK2dQbH4m0+xzBX4VlYoIZgoFfkDzlwQs2dIlV2vazaTiiH
	 P+hqhqp2mQ18c5fOuGamxXgZ8ZRKgm/VFGeg0kI9WpydLld0vVXmH+O8jEURBqhQS4DKO
	 wntdkk6GR0V/cPYf7WO9hMz3MBgPwlGLS+Hj5LnJfgiGs/Bcc5xLtQFhPhjVPFMfTpdC4
	 3YBsCAFGCJ5ZP7A8+VpYC71HGznDUsDvPL+EGVxaN3A3MKme6UHwUZyY13P2HSluPSmwF
	 BQagblnMY4P8AT6/Hqc1+39kVzm1Mkw6287494KJCQzjmYfezUCUv/9bR77uQD1EPKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=bE9mA9VUFjJWzSLkt7lUicTZhZwKtVWih7CZHgEJRKA=;
	b=uEJR2xlo4LkwgF4HGFYKVOAvL1TOMqByssW+CDFvaEaRhVLrytw3FV6Ccwek+h6kDtZ7
	 X8KJUNboYyV1D/JuB2xY1SnYDBkP1UMAMrsmRGteZ3vCjAzgB2EB0r10NXJqGlHy/uZ2E
	 ZBSxJNy78B2VGJ5Z3C/Jyr3PiLlzryt91LZVQl0jZptNddk5zJCi7K2RsNJLDHN6uZucO
	 MTlzyyk6Q82+u1Anx5qKmO3GVY9688QH2RgRPFdrX3hK0UA4NRGJT+6AIhlAUbl1bFB37
	 83fyOdHv7U33GhG51riuNdZ+yipXvsUjvLuRFR23fRPzFIQWkEeZ1yQrPMq5oyWlTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuT8d2Jv;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2620B606A31F
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 04:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2620B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuT8d2Jv
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4358823eec.1
        for <linux-pci@vger.kernel.org>; Wed, 23 Dec 2026 20:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087955; x=1798692755; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bE9mA9VUFjJWzSLkt7lUicTZhZwKtVWih7CZHgEJRKA=;
        b=EuT8d2JveMO7ErqbAumB5a9UzlnxzywYtwYoY42pXHCun1RHUiHloFzHQcK3iPHv1u
         VlC6Gxg96+OvGBoT033dpYkKsg62xzvngGJwsPzFHYIHsofzxgTISzUQxyBf6mPCDA1k
         tEl8Iz7YWA15SPpBU8oS2LzcMB1BE/+1rku4LxcywWpT4odRgnv+QaytsqBBMz2W3YN3
         7JCAXy51CFPIBayuNavStpOVkF1vUNVlRPTa3QwdYJd+eFf66exmVeVuOO+EAn79z8Cu
         /kT0UBJuDBPzF4/q7Q2EKBM00ryZZqC5wdeHSKr65yfXn4o6LjhkrIhdMouEA/Y85UgD
         6Dvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087955; x=1798692755;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bE9mA9VUFjJWzSLkt7lUicTZhZwKtVWih7CZHgEJRKA=;
        b=FhMQS9rrqBhGSR5JlTegjpftxlstu8/yK9rwk0G7UWYmcScxWgJiNrzsHlkcRSLciZ
         RYTOYRmpY405hC5BFmlQPs0DLdlXwbMbaoeIkh8ODhShVwYnRGfwzC+lx3a6AcO5gwW6
         zhcnIcFYC9t8YVFjRJ8fdmknGwbXevo49DDVxCsf2MXYezABJxseRgvWsmZMS6dVDiEA
         uCF3YL+SD/Tbs5Apa4iA5sm1Il+Ns2+lpXtZ5jH1fbutIQz99sYwQESigUACweSenj4s
         fQwIjOYJQwkP950LR68xmhJ+KYpnphZUQ6Qf+T+GG1bwBVJc5r71hPAUD6VErxgpv/AY
         pIhQ==
X-Forwarded-Encrypted: i=1; AL+hErEYS4NNs86Pkix6zjHmJbz0XNIyTc46b69jGOJfkJfXHNEqD/EePOvprdxp21QCRMd3RZvy66bl5JA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQJBkLKZeiifbEcBI1sV8R3gtghyds2iWHtXqbjewQRD55LmQb
	hXs0DRbHNUzjTRYCx7tAA69rIRtELaegYN4C3zJVjn+OH9lt7nimlAFj
X-Gm-Gg: AZFdTZdDtuAAkmJOnY/Me81HoxvKLlTjfT3X8h6SBMqb86Y+cz9Uw+08NFxgF0ryulq
	PjIxdMqHzAmrB/8u0mzkHzLMKH/d3grlryyvU9NHSukTPEyOmp7p+WC2aFujmcvu+eX6q8AWvH2
	rzDA3cBHeWj2fma63t5xbFgiRxiWY161dpH3h0oA40msRZmgqcQPv1XipQvuqLa5iv9qdi3SkSv
	1xjtQZ5Biy7ig6R1X10XO0m9RcIV3LLj7Qd8rXuydhvVs1CAJ7mFCTLR5RWGXUke2FkQKGVNqK9
	zM9qqKuqKzt8j7DWXga0LuGUBNLFyNsTRRVYdqBrLiJKtkUzSDMQZ/V0apaRYhzUAENKPUyLter
	n23maMZJYzkcE+cQ6JnKiskGHJC4RH48dGZrqWxuTGPwNzE1cVgueSzo9W5J9coafFZsW8sOfa0
	Q0+kz7o72dC30YZUMP9eh4OGP+GpTlw1vlBR2BaO9qBQG3gLqMaKaBhpbyrQPIBa+UgI13yZk2w
	cz8sKbOusTgSO4rzOzJ2+TV2UOaQaUVxxy2BENwhUhwes1Pp83OffIAj15haLppcx/Yzbf4k4GX
	vZqEeFXNd1uBzAittySvQ6oElVUWHgjSvNcDm+zWOhQbV97cFYM=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr9207871eec.4.1798087954982;
        Wed, 23 Dec 2026 20:52:34 -0800 (PST)
Received: from raiz ([45.251.35.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm50056878eec.26.2026.12.23.20.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:52:34 -0800 (PST)
Date: Thu, 24 Dec 2026 10:22:26 +0530
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Greg KH <gregkh@linuxfoundation.org>, bhelgaas@google.com,
	skhan@linuxfoundation.org, jkoolstra@xs4all.nl,
	linux-pci@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] PCI: Fix use-after-free race in pci_find_bus()
Message-ID: <ayylCmaw7n4HqHwx@raiz>
References: <20260812024713.4958-1-raizudeen.kerneldev@gmail.com>
 <2026081227-sandy-imaginary-fa49@gregkh>
 <anwgQ4MtqfEOWQCu@kernel>
 <2026081203-tradition-coeditor-2048@gregkh>
 <f935c2f1-02be-e9f6-0e12-65376567f740@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f935c2f1-02be-e9f6-0e12-65376567f740@linux.intel.com>

On Wed, Dec 23, 2026 at 02:38:31PM +0200, Ilpo Järvinen wrote:
> On Wed, 12 Aug 2026, Greg KH wrote:
> 
> > On Wed, Aug 12, 2026 at 12:56:59PM +0530, Mohamad Raizudeen wrote:
> > > On Wed, Aug 12, 2026 at 12:00:33PM +0900, Greg KH wrote:
> > > > On Wed, Aug 12, 2026 at 08:17:13AM +0530, Mohamad Raizudeen wrote:
> > > > > pci_find_bus() iterates over the list of PCI root buses using
> > > > > pci_find_next_bus(). This helper acquires pci_bus_sem, retrieves the
> > > > > next bus and drops the lock before returning the pointer to the caller.
> > > > > 
> > > > > pci_find_bus() then uses this pointer to check the domain and traverses
> > > > > the child buses via pci_do_find_bus() without holding the pci_bus_sem
> > > > > lock.
> > > > > 
> > > > > If a PCI bus is concurrently removed for example via hotplug between
> > > > > loop iterations, the from pointer passed back into pci_find_next_bus()
> > > > > becomes stale, leading to a user-after-free when dereferencing
> > > > > from->node.next. Additionally, traversing the bus tree without holding
> > > > > the lock is a race condition.
> > > > 
> > > > Did you find this actually happens?  How did you find this at all?
> > > 
> > > I found this purely through by reading and reviewing the code, while
> > > analyzing the locking patterns in the PCI subsystem. I have not seen it
> > > crash in production, but the race condition is statically clear from
> > > reading the code.
> > > >
> > > > > 
> > > > > Fix this by iterating pci_root_buses list directly using
> > > > > list_for_each_entry() inside pci_find_bus() while holding the
> > > > > pci_bus_sem read lock for the entire duration of the search. This
> > > > > ensures the list and tree structures cannot change while being
> > > > > traversed, eliminating the use-after-free.
> > > > 
> > > > Why do two changes here, and not just make a patch series?
> > > I did both in one patch because they are connected. Since
> > > pci_find_next_bus() drops the lock early, I couldn't use it to hold the
> > > lock for the whole search. I had to change the loop to fix the locking.
> > > > 
> > > > > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > > > > Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
> > > > > ---
> > > > >  drivers/pci/search.c | 20 +++++++++++---------
> > > > >  1 file changed, 11 insertions(+), 9 deletions(-)
> > > > > 
> > > > > diff --git a/drivers/pci/search.c b/drivers/pci/search.c
> > > > > index e3d3177fce54..f50e83061b76 100644
> > > > > --- a/drivers/pci/search.c
> > > > > +++ b/drivers/pci/search.c
> > > > > @@ -142,17 +142,19 @@ static struct pci_bus *pci_do_find_bus(struct pci_bus *bus, unsigned char busnr)
> > > > >   */
> > > > >  struct pci_bus *pci_find_bus(int domain, int busnr)
> > > > >  {
> > > > > -	struct pci_bus *bus = NULL;
> > > > > -	struct pci_bus *tmp_bus;
> > > > > +	struct pci_bus *bus;
> > > > > +	struct pci_bus *tmp_bus = NULL;
> > > > >  
> > > > > -	while ((bus = pci_find_next_bus(bus)) != NULL)  {
> > > > > -		if (pci_domain_nr(bus) != domain)
> > > > > -			continue;
> > > > > -		tmp_bus = pci_do_find_bus(bus, busnr);
> > > > > -		if (tmp_bus)
> > > > > -			return tmp_bus;
> > > > > +	down_read(&pci_bus_sem);
> > > > > +	list_for_each_entry(bus, &pci_root_buses, node) {
> > > > > +		if (pci_domain_nr(bus) == domain) {
> > > > > +			tmp_bus = pci_do_find_bus(bus, busnr);
> > > > > +			if (tmp_bus)
> > > > > +				break;
> > > > > +		}
> > > > 
> > > > Are you sure this logic is the same as the original?
> > > Yes, I used list_for_each_entry() that does the exact same thing as the
> > > old while loop, but it let me keep the lock saefely for the whole
> > > search.
> > > 
> > > > pci_find_next_bus() does grab the needed lock here, so why do you think
> > > > this is racy?
> > > You are right, it grabs the lock. But it drops the lock before returning
> > > the bus pointer. So the caller then uses that pointer without a lock and
> > > passes it back for the next loop. If a bus is removed in that moment,
> > > the next call reads freed memory.
> > > > 
> > > > And pci_bus_sem is just for root busses, not the individual busses,
> > > > right?
> > > It protects the root bus list, but it also protects the child buses.
> > > Since pci_do_find_bus() walks through the child buses, needed to hold
> > > the lock to make that safe too.
> > > > 
> > > > How was this tested?
> > > I compiled ir and booted it in x86_64 qemu vm. It booted fine without
> > > any PCI crashes. I will run the same test on v2 patch before sending it.
> > 
> > Booting in a vm is very simple as a vm does not have many PCI devices.
> > Try it on a real system with a big topology as well as a pci hotplug
> > system please.
> > 
> > Also note that this function should only be called when pci devices are
> > being added to the system, so odds are it can't race with a device being
> > removed due to the pci bus lock in the first place, right?
> 
> Hi,
> 
> I don't know why you assumed this function is only called when adding 
> devices?? There are unlocked callers that are unrelated to add (e.g. 
> pcie_pme_handle_request()) but the race window is somewhat small.
> 
> The port itself is well protected in PME's case but not nested buses 
> underneath it (beyond the direct subordinate bus) nor its siblings.
> 
> Another caveat: once this function drops pci_bus_sem, something should 
> keep the bus alive which in PME's case is also lacking. Thus, this should 
> also take reference before returning the bus (and the callers need to 
> adapt to that changes). (Needs a patch series to do those conversions.)
> 
> 
> The change should use guard() though so it becomes a two-liner instead of 
> all that goto/label play.
> 
> -- 
>  i.
>

Hi,

Thanks for the review. 

I will again work on this as a patch series, use guard() to hold
pci_bus_sem for the whole search, take a reference on the found bus
brefore releasing the lock and will update the callers to release that
reference.

One question related to API, pci_find_bus() is exported, but
pci_bus_put() is internal to drivers/pci. Should callers outside
drivers/pci use 'put_device(&bus->dev)' or would you prefer exporting
pci_bus_put() again?

Thanks,
Mohamad Raizudeen.
