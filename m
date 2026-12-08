Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754174;
	b=2DnJrmTylusLpXsA15MPSFgeJQs8VycvxxEhCI0K+bVkvJ3rtW2ECv3uMzNEuIt5BUaQ
	 nGO+deFVm1RGbFmFOSaorLuBFTLbbb2RZab4khTDgyoInv1ibn9up9Eic1tAj8mRRkaXM
	 4o6ieusxK+q4aws7N0qjf36Spqdd0Z12VWImH0TAmPrCjgmkFzTgfVWeOurzg7dGZ6ifO
	 eRptxyYm+wQ8KviBhh8/ETI1KMa7TivxZUSkZSCI1XT9hHxkBVU20652y04F+0H6NR3Gs
	 RBQCEShdiBLwrVIwPOXlRFrXHgOKjQVQgufo7Jlriuj9XhSHR18ERf7BDTnxFBd0BDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YEr2e+h30WGiirSIoLDDM4amsJrL2/0NkvogGCKcsWg=;
	b=C4tstY8hBT5B6JbFLfCCp8vLsKsfniibhTYvBxnwRZ8hzE9Ezy325Jt4HKy7k0eyM+Ag
	 x6bht0VrSYsXrl2A58Kd10MtEM19m2DbTUq7yCDWxIyTHVEdNu3AMnsfO9wNpD1vZAC+h
	 6F2bUwe6+P8opAuOgu9QXVCYvkczEo13dS+6wc27tWqn0g3IcHZt9iDhOdz3PGKNm3bZp
	 /aGTz7SgC4yxSeN9jDYKOA3PxrIx4o2AdCxneQlgZ2+2gT/cvLecCCkGg3gndoUXjcwvF
	 hTzGECkbOd727tQVZIUHF1ruEodY+LdDMlz62t/UwZ4xXEMAStHH/s4eFuxpSQFXrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdDLQrjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D7F606A31D;
	Tue,  8 Dec 2026 18:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdDLQrjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAA7D1F0092B;
	Tue,  8 Dec 2026 18:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754174;
	bh=YEr2e+h30WGiirSIoLDDM4amsJrL2/0NkvogGCKcsWg=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=mdDLQrjwyf3JfP9mVdgjlLdJftqj6EOniWcOcwaxM7gv2JOxCeBxbbQLG/WBd61Jw
	 Ho7D6ME1S826sYKdsqYgibPxScWnxocttR+gQtOYVcqbQYzqqg4pX36mktdc+xZ/8h
	 2Z4ESyEHU3PQSkAWV5EI/OZ54Z0LzWsokFX0RNb9txVQ4KAHm9cVmL76YEkmBUM2FH
	 ADDfbbsgSFCE5EdKq2iPjacxN4KhIf9S2MOGJkdYe3rl053x3cwQbqnYvE6Y03X8hg
	 mKNShn2Oh3x+h/nwl1I5so7Vek7D6fvlo/uaAG/G15KjfwUKVbNHznaXTjLwEO6gjk
	 V6Lown8yc6CXg==
Date: Tue, 8 Dec 2026 12:22:52 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Michal Clapinski <mclapinski@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, linux-kernel@vger.kernel.org,
	David Matlack <dmatlack@google.com>
Subject: Re: [PATCH v2 0/2] PCI/DOE: Speed up mailbox polling
Message-ID: <20261208182252.GA1575697@bhelgaas>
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
In-Reply-To: <20261103163101.1696520-1-mclapinski@google.com>

On Tue, Nov 03, 2026 at 04:30:59PM +0000, Michal Clapinski wrote:
> The DOE code waits for mailbox responses by sleeping
> PCI_DOE_POLL_INTERVAL (7 ms at HZ=1000, 4 ms at HZ=250) between status
> reads. Every DOE-capable endpoint goes through several such exchanges
> during enumeration: an abort when the mailbox is created and one
> discovery exchange per supported feature. Each pays at least one
> interval, even though devices typically respond within about a hundred
> microseconds.
> 
> Patch 1 fixes PCI_DOE_POLL_INTERVAL being 0 when HZ < 128, which makes
> the polling loops spin for up to a second instead of sleeping.
> 
> Patch 2 replaces the fixed sleep with an exponential backoff that
> busy-waits briefly while high resolution timers are not yet enabled, as
> is the case during enumeration at boot. Time spent in pci_device_add()
> for an NVIDIA B200 GPU drops from 45.9 ms to 6.4 ms.
> 
> Changes in v2:
> - New patch 1, fixing busy-polling when HZ < 128.
> - Patch 2: share the fast poll with pci_doe_abort() by moving it into
>   pci_doe_wait().
> - Patch 2: replace the fixed ~2 ms fast-polling window with an
>   exponential backoff that busy-waits for its first ~255 us, but only
>   until high resolution timers are enabled.
> 
> Michal Clapinski (2):
>   PCI/DOE: Don't busy-poll the mailbox when HZ < 128
>   PCI/DOE: Poll briefly for a response before sleeping
> 
>  drivers/pci/doe.c | 49 ++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 44 insertions(+), 5 deletions(-)

I'm OK with the polling approach but will wait for a response to David's
questions at https://lore.kernel.org/all/DNCCOZQVWA7E.336UCT8YKTMM8@google.com
