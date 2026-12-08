Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733839;
	b=qesbWI3cUByNAP7GHazAageT9HquiiW266tQ5Xhd6+AxgOdQ5KghnlTX0HdnBzFfthTd
	 yLPiv5vs7gTT3T8Gs/X4nS9NpP8NYEbs7W7ET6JUU8X5pafinv9Q9y3YbP1UXomad0t9i
	 QYQSnhO0qP9zFvwVEmnu8w8Ut5F/dB9xQ8Q+UOtEqDvJgnXzE0rmGsDs+DgDAhlj2Xu9P
	 KSypXb02iP3m9dTuSkUOwp7o0hOst380EbKKPobz69KLz0FbMKwp6lqf//8R5nw0NfreC
	 HD3i+Rcl7jbcm6Qlih6O8tYuTYEDDzGZs5lQmQ188GDQg1QTFdoJN1amqmsRSvUruSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=90SbW/90zS9yAuCuKO3bCOU/WOknwtJ1ilePbdUNu5U=;
	b=y5ZIR8fznjm0lhzZ17LCbMjehglSXlzUbRJ2RsGPpi051WlLt5oWx7/wRimA3HFJD7AQ
	 uTeOEsSKbbtyydFJIvVNkxkZm6gLaervrsxNF2YwEpNiKax4TodyT+rXK7mLWNdN8nfya
	 yKuI60xeK8NfOvVPO/wC39lh6ddaVSbibe626FMpqkQLAoSh6YFVzxZZGkocZhc78gcyY
	 r9JyqVKk1xulltFPfVJWz2fdvpLirxkyc1VZd7M8z6/gRye1ycgcvB0ShUGzONvZ1Y7H3
	 6TQRZTPK4qW/V6ZVMly8fvySU/lAsKrIZFWqhyYqrIuZy63KVAbKN/RccqymKWY0Cow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQyzN6OP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56684606A31D;
	Tue,  8 Dec 2026 12:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQyzN6OP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB86F1F0092B;
	Tue,  8 Dec 2026 12:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733839;
	bh=90SbW/90zS9yAuCuKO3bCOU/WOknwtJ1ilePbdUNu5U=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=jQyzN6OP9U704nCiq/uX0JpsLND74JX4VHaRVELRHzCpf/mLn/GTQR1Iy3nCmNnI0
	 EdE85vwej0Z6Xy5tocaM814BmMN7Q+dUDISTebda2fsF9PBldkwV33X92OhYmatUpJ
	 zfBWTPJHXZKKGohC72wyiJdWzOP8cKMilL2iVe7y3lirLl3BsQ1Kxn95AMNT4oMcFy
	 b4kL8DEdUVQRFHRDDwvhKjKaLa9DI2JcXgIXOkOtwLGZJI5KmI8otzjI0RQQ7KIg04
	 DJ7WLUOWyVVEN2t3q6NqTPkzB4oxjRYLZoZbpbUyRspUI1MYhOImjjFzOCBRqS3Y5a
	 86iMpJIA52xUw==
Date: Tue, 8 Dec 2026 06:43:57 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: "Li,Rongqing" <lirongqing@baidu.com>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?562U5aSNOiBbPz8/P10gUmU6IFtQ?= =?utf-8?Q?ATCH_v3?=
 =?utf-8?Q?=5D?= PCI/ACPI: Initialize the handle in acpi_get_rc_resources()
Message-ID: <20261208124357.GA1552279@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bdd81bf2c07443ed9850d578f1cbe7c0@baidu.com>

On Tue, Dec 08, 2026 at 02:57:32AM +0000, Li,Rongqing wrote:
> > > acpi_get_devices() returns AE_OK even when the namespace walk finishes
> > > without a match; in that case its return_value argument is not
> > > written, because it is only updated when a match terminates the walk
> > > early.  The caller passes an uninitialized acpi_handle, so on the
> > > no-match path a stale stack value is handed to acpi_fetch_acpi_dev(),
> > > which treats it as an ACPI namespace node: acpi_get_data_full()
> > > rejects a NULL handle up front, but the garbage value passes through
> > > and is dereferenced in acpi_ns_validate_handle(), which may crash or yield a
> > bogus acpi_device.
> > >
> > > Initialize the handle to NULL.  A missing match then makes
> > > acpi_fetch_acpi_dev() return NULL, and the existing NULL check on the
> > > returned acpi_device turns it into -ENODEV as intended.
> > 
> > Thanks.  Can you distill the subject line and commit log into
> > something more meaningful?  This is basically line-by-line
> > description of the code, but I'd like to connect it to the
> > higher-level issue.
> > 
> > I see that we end up dereferencing a garbage pointer, but I don't
> > what situation causes this.  Since you mention 169de969c018, I
> > guess it's because acpi_get_devices() looked for a device
> > ("AMZN0001", "HISI0081", or "CAVA02B"?) with a _UID that matches
> > the _SEG value from a PNP0A03/PNP0A08 PCI host bridge and didn't
> > find one?  So is this a symptom of a firmware defect?  Obviously
> > we shouldn't crash even if there is a firmware defect; I just want
> > a little back story here.
> > 
> Yes, that's exactly the trigger.  The three callers ask for
> "CAVA02B"/"HISI0081"/"AMZN0001" and acpi_match_rc() then compares
> _UID against the segment taken from the host bridge _SEG.  If
> firmware doesn't provide that device (or provides it without a
> matching _UID), the walk completes without a match;
> acpi_get_devices() returns AE_OK in that case and leaves handle
> untouched.
> 
> It can be a firmware defect, but at least the Cavium PEM driver
> treats "not found" as a supported old-firmware configuration:
> thunder_pem_acpi_init() falls back to computing the PEM resources
> from the segment number when the lookup fails, and the other two
> drivers should just fail probe.  With the stale handle they
> dereference it in acpi_ns_validate_handle() and crash during host
> bridge enumeration instead.
> 
> There is no field report; this was found by inspection while looking
> at the AE_OK-on-no-match behaviour, and the PEM fallback shows the
> no-match path is reachable with existing firmware.  It probably
> stayed unnoticed because a leftover zero is rejected by
> acpi_get_data_full() and zero-init-stack builds hide it completely;
> with CONFIG_INIT_STACK_NONE it is whatever the previous user of that
> stack slot left there, which CONFIG_INIT_STACK_ALL_PATTERN turns
> into a deterministic oops.  V4 will rewrites the subject and
> changelog to describe the problem and this back story.

Nice work noticing this all by inspection!  We don't need *all* the
details, just a brief description of the higher-level circumstances
that lead to this.
