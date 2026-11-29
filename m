Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946712;
	b=pM362uOB8ViOHc38jjPM3Xo7xChCpRZrLMvXOkYm5/ujzI04F9BtTI9jjJvM5ZiFItNF
	 KuYGpFm3WEeV/rdKz18nNIbspkgjuNEtWjglYUlrqxtL1f0X/1inmPduS3gnnZobq4FxC
	 +/3rG+JMnnjfsntrn5QX7bW6Ki8ifQmCiJHs6KBVhTcRazbHbF21J1inEOTT+KwhK3Rsg
	 B7eLKvb+egf+iwP85SmwMJUtJeY/Pd0qUhCxFfRWot4btm72TuGg/vCbADjr3R/J8OCDd
	 bHD00MPwnxIMG+/OCOdPM5pkJtBbOuLSHBrEn8ZwYDzdtBo4vFmntQZDupA/pccCshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mr64Z7Wp/UoWUrgIkf7o1iAuwzY2dg578uAAP0ejKuI=;
	b=NY/NpUGAcefP9aYVL4phz0+x5d8W4B+djp/hwQOHZrN0/s7W18pf7euDn1Fb2I1NnnqH
	 o9YqaZzgpDZMtm5RFvbEd52YinlJb8P5aqbn7+o5Jp6nAbYKGlS6YZitGg+uHuq+UpwNO
	 f9GrDNKP496GILOKTeeqAjxbQxzA8tZWsCWM1xEW2/Ep5mw8ByQ2VISPrWuQhXKelf5M1
	 5FszG0ixDw4QoXkUKH9yKj3E4sEHWmpb7W8djhnetFp6ux7cA8wGz1Fv27AREKHOsQ1lW
	 UpwMIydUeNFWDFSg7QDVF8YVWgT8/0bOXhhkDfbj/VUnpDVwulBYdMUDIj2eB8CJrcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyakO0MW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C13606A323;
	Sun, 29 Nov 2026 10:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyakO0MW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC34F1F00896;
	Sun, 29 Nov 2026 10:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946711;
	bh=Mr64Z7Wp/UoWUrgIkf7o1iAuwzY2dg578uAAP0ejKuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kyakO0MW9FQa0Lg2MvF3LD5WSeu1lA+LenfZolb6E18+9XNtbA18GV3hJFtXJDI3f
	 Zj6rLM0eHfl5Vch+Vvp+Y2jqHCeZe5Jg1K/znMJTu4rG8Mxeez+ZeioTCgJeO6p1Uh
	 YPG4Tu9nE50Ia4hvQv7ZuQCoRWmbxesmQnDcrYxU3G5j85YmotfSr+JgN7febQWxVn
	 P9ZxyNifaiQeFp+34gv/bC+EsjrXCYzIVWSDpW7OQYJWdwdTjc1Lk+amerUMc8dHVN
	 Xo+VHZsIN+Gx60FUAltWYRobQjdPO7Ll0gtDGDYQRDNYKDgRMHy17Lan1+ske2emAy
	 YCup7Bai9dC1g==
Date: Sun, 29 Nov 2026 12:05:04 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Matlack <dmatlack@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH 6/6] kho: don't reference subtree blobs as FDTs
Message-ID: <awv40OGAMkYtlFdZ@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
 <20261127122536.3708770-7-pratyush@kernel.org>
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
In-Reply-To: <20261127122536.3708770-7-pratyush@kernel.org>

On Fri, Nov 27, 2026 at 12:25:32PM +0000, Pratyush Yadav wrote:
> From: "Pratyush Yadav (Google)" <pratyush@kernel.org>
> 
> KHO started out with using FDT for all subtrees. This is why debugfs
> used "sub_fdts" as the directory name and in the code. Since then, KHO
> subtrees started also using raw C structs for serialization. Commit
> 4916ae386760 ("kho: rename fdt parameter to blob in
> kho_add/remove_subtree()") updated some of the code to match this
> reality.
> 
> Still, references to sub FDTs were left around. The data structure to
> track the blobs is still called fdt_debugfs, the list of blobs is called
> "fdt_list", and most importantly, the subdirectory holding them in
> debugfs is called "sub_fdts".
> 
> Update all this to use blob in the naming.
> 
> The only functional change is the rename of the debugfs subdirectory
> from "sub_fdts" to "sub_blobs". Everything else is a pure rename.

Without FDT 'sub' does not really have a meaning. And I feel like 'blob' is
to vague.

Maybe 'payloads'?
 
> Signed-off-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> ---
>  kernel/liveupdate/kho_debugfs.c  | 50 ++++++++++++++++----------------
>  kernel/liveupdate/kho_internal.h |  4 +--
>  2 files changed, 27 insertions(+), 27 deletions(-)

-- 
Sincerely yours,
Mike.
