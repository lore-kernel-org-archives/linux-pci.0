Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675246;
	b=3zcKXrMFgqd4cfRj4pSwZgxSxruKjzrId2pPj70VwHyxSkFHnOcRMqfxZZyE9ioqThzh
	 NDxXwog0UKxXufffQUJEugUysvdpxPZsyAoulQG/4LapvJbhyyby5cSMVfORJPRTDSGQf
	 OkpphdWtym30gRwzJ6YHXAqku991D63ak02aSlmD4JOHDpJohUThOwS20oMWn8NrToBMk
	 UT777WjCLkFh4b72uo9pjOfJSGdlA9QxPEgGXXEw75bkxmdrpbsd23jR8D86uSOZfH3ky
	 x6Y/I+A4QIEbP30BYBJaC6Gm6ZtnFur66b4D4hsR5qx6X5uFBPVBWlDR4M8uetKt5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675246;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=rUvOWw2A2sltlBk1CqeKQ9AW4PbkxOVFfShS4K5AmO0=;
	b=Q5LEtdYMKG2wxBSqF5NKE0V9WtAu6V4D7+08wMy1Go/klBlKC5fyG/5fOLvo3wZJNZgP
	 7WsN9UN+JvUwN3VZ/hxgbkyIsWpnKK9EwcodUUP52qEgg1hWKqbS+TwN0zDFjk3+n2B1W
	 9VvDhquI8ab0cM6j/XNnKnH1vieYKA/7uFCxUdT4bEUPuRkRf0ELqinF4Cxs2k+3Ge8Mo
	 6ry7rF6sk/LwKZ12j1EWKdyy+5xvbJ+qitRhunRH827YwCjep6ON8D3bxFn7pLnUZheEE
	 rGk/zQOkL3k2FpsBOQDq2LpGPEjyAsF0aBZYCrlp7QwUgPJRcJrRe6h2dvFbcwBi4jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHPHJezC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BC6606A31C;
	Mon,  7 Dec 2026 20:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHPHJezC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 873CD1F0093B;
	Mon,  7 Dec 2026 20:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796675245;
	bh=rUvOWw2A2sltlBk1CqeKQ9AW4PbkxOVFfShS4K5AmO0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DHPHJezCx+1lQb6iCKfoOixqJvRZ0OOw7QDZeNDmhyMqffYsPWPx3cnl/X7n05BZ8
	 9PvkjW2r4NmRy0CMbBLX3qUABIixT6tCBIqB6an+axtTLrZczjlKXiPXfVjw/wMbJa
	 +E6TlNT3ypTyoWRduEIUn6XeMpwin92aCWfEEPbhTpmcoZOYNoTeUsTSWhRGTL/UHG
	 TPrjVDIDa7WlfVacGb77B4CRKnllfErAFjJMJHAvoXC3olmhN5b1yYLeKJ2zwYVUMD
	 wKYcfIaXnqB2xISh0/MZ/uvAGfzM4bh6EpN5LTlSl0rtoeGF2MVy2D11LGXbM/LWct
	 d2mDtKlsUTqsQ==
Message-ID: <sashiko-outbox-255015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/34] gpu: nova-core: mm: retain BAR1 reservations
 after unmap failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alok Kumar" <alkumar@nvidia.com>, dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org
Cc: alex@shazbot.org, jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, tmgross@umich.edu, markus.probst@posteo.de, jhubbard@nvidia.com, apopple@nvidia.com, joelagnelf@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, dri-devel@lists.freedesktop.org, peter@colberg.org, xinmengs@nvidia.com
In-Reply-To: <73b6cbab5dcbbf1173e7302bb441287d89b694f3.1796642647.git.alkumar@nvidia.com>
References: <cover.1796642647.git.alkumar@nvidia.com>
 <73b6cbab5dcbbf1173e7302bb441287d89b694f3.1796642647.git.alkumar@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:27:23 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] gpu: nova-core: MustUnmapGuard::drop() logs misleading warning
  on failed unmap
- [Low] gpu: nova-core: missing Fixes tag for Vmm::unmap_pages()
  VA-aliasing fix
--

commit 7348f8bee9987f3fb770ac570aa8ae684276e53c
Author: Zhi Wang <zhiw@nvidia.com>

> gpu: nova-core: mm: retain BAR1 reservations after unmap failure
>
> Vmm::unmap_pages currently returns a virtual address range to its pool
> even when PTE invalidation or its TLB flush fails. Hardware can still
> use that mapping, so reusing the range can alias a live mapping.
>
> Borrow MappedRange during unmap and release its VA reservation only
> after invalidation succeeds. Disarm its drop guard at that point and
> reject a second unmap of a range whose guard is already disarmed.
>
> Keep BarUserAccess's mapped state until unmap succeeds, and update its
> callers to pass a borrowed range. A failed unmap leaves the VA reserved;
> callers must retain the backing storage while hardware may still access
> it.
>
> Extend the MM self-test to unmap an old range after its virtual address
> has been reused. Require the stale token to fail without invalidating
> the new mapping.
>
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Signed-off-by: Alok Kumar <alkumar@nvidia.com>

[Severity: Low]
This fixes a VA-aliasing bug in Vmm::unmap_pages() and keeps
BarUserAccess's mapped state until unmap succeeds.  Should this include:

  Fixes: 4e4182282d4e ("gpu: nova-core: mm: Add multi-page mapping API to V=
MM")
  Fixes: 159427b21352 ("gpu: nova-core: mm: Add BAR1 user interface")

[ ... ]

> diff --git a/drivers/gpu/nova-core/mm/vmm.rs b/drivers/gpu/nova-core/mm/v=
mm.rs
> index 51b500a272339..49b1e5db14984 100644
> --- a/drivers/gpu/nova-core/mm/vmm.rs
> +++ b/drivers/gpu/nova-core/mm/vmm.rs
> @@ -324,23 +324,25 @@ pub(crate) fn map_pages(
>      }
> =20
>      /// Unmap all pages in a [`MappedRange`] with a single TLB flush.
> -    pub(crate) fn unmap_pages(&mut self, mm: &mut GpuMm<'_>, range: Mapp=
edRange) -> Result {
> -        let result =3D self
> -            .pt_map
> -            .invalidate_ptes(mm, range.vfn_start, range.num_pages);
> +    ///
> +    /// A failed invalidation retains the VA reservation. The caller mus=
t keep
> +    /// the mapped storage alive while hardware may still access it.
> +    pub(crate) fn unmap_pages(&mut self, mm: &mut GpuMm<'_>, range: &Map=
pedRange) -> Result {
> +        if !range._drop_guard.armed.get() {
> +            return Err(EINVAL);
> +        }
> +        self.pt_map
> +            .invalidate_ptes(mm, range.vfn_start, range.num_pages)?;
> =20
>          // TODO: Internal page table pages (PDE, PTE pages) are still ke=
pt around.
>          // This is by design as repeated maps/unmaps will be fast. As a =
future TODO,
>          // we can add a reclaimer here to reclaim if VRAM is short. For =
now, the PT
>          // pages are dropped once the `Vmm` is dropped.
> =20
> -        // Free the VA range regardless of PTE invalidation success, so =
that the VA
> -        // range is recovered even on failure (PTEs may be stale, but th=
at is better
> -        // than leaking both PTEs and VA range).
>          self.free_vfn(range.vfn_start);
> =20
>          // Unmap complete, safe to drop `MappedRange`.
>          range._drop_guard.disarm();
> -        result
> +        Ok(())
>      }
>  }

[Severity: Low]
Should MustUnmapGuard::drop() in drivers/gpu/nova-core/mm/vmm.rs also be
updated to match the new warning in BarUserAccess::drop()?

Returning early on invalidate_ptes() failure now leaves range._drop_guard
armed even though unmap_pages() was called.  When that MappedRange is
dropped, MustUnmapGuard::drop() still logs "MappedRange dropped without
calling unmap_pages()", which is misleading right after a failed
BarUserAccess::release().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796642647.gi=
t.alkumar@nvidia.com?part=3D9
