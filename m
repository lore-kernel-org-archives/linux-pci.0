Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994745;
	b=ijDFP5Ra+qk1SCFeapjQAoyCSGiDt5tIllZjXCRI7CoikBZmk4W6FIPniOFsK75a+g4o
	 DTBEIAY2XZJ1Bix7OkpKU31MbZr7u9Cgk6Pz4GQhRQdy6MGT+cq6s8FL3vAAJ7ZcME4gJ
	 6052wUBtM/wGGhTdk1sWpddJBBQT8xWO6BETi1P0VEt458w7aFGYeG9BZ9BgGzmG7fjru
	 AKbZ5AbYK0JpmiyCgLYZEvJg2eitNZjPzoFfw3ADvQsxI2/7yflhPZ05KIvELQbXFKtSd
	 pHUy0UvDAink+yOlWN5gLaE6K08JmvxjQdGSV6cdT9mQLoILGGZd3XtZ+0hXo+6cV+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=An701XOmG6uy2lLHRnC0y8Dcm9gvETqGcrXiAtp/vYs=;
	b=Tmm8kS55rJ2QPdZaPaXoWwciRNWeBtTxHjvQxlwSWvd5oEJmUmO/q+JE8uaiejERLVEf
	 PSSLJ6OOGtXXj0H+H9cyUlLIhApHVngfiAkWPT2+u45TlGwvMR+WG3i0vsBQRq4riRt+v
	 ugkvirJlsBGau9bt3x7xXy+7s0Q4xfF4/3GopTXDjErrb8fQzjY66/ihmV4uGkupGgErP
	 My9eLPkTAK2v5r70amwi6B5tM7OVoFhdVX43NmL11UysXGt6w9IXMsJ2yyOkYe/r/f3Zd
	 9LXqfV4IXVifPDTklxD5ioPNE2k1f/SdLYM8b4fK5X/osjckPtXXhuTiopVzLCDTqjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cpH1/UUD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEE6606A31C
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 23:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEE6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpH1/UUD
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c14a204305so6567841e87.3
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 15:25:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994743; cv=none;
        d=google.com; s=arc-20260327;
        b=mTOItoQwSHIBN2ndb7Cjo31ii5VpesPywawmMNyhUBGdMkEtbqvgSv7xY7acdibTU2
         ajnwuln2DXOSHl8PbJAAmoIKbi+8tx10N0g3HhzPD74YB8y6JcRgCYahRi2Rhp1dUrHl
         Wo8cl2tK334s3301CAbmo/tXUaWdpJg03f3ZEbUuTEbU/lTvjL3NkbAj7woDMCBvZ8O7
         2CHaff6425GDo2pOnXOyWTGiPRE1mGSkzS5VRgTU4LN2PFvq9Cuj90yHus1NikWUNPFK
         GsNk5qAgO3dzfDDTFA37ZLzlincnMwkrPGRnmLK+mSKn/+ll1ESKMmK321AlsFxE6riE
         JHvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from:reply-to
         :in-reply-to:references:mime-version:dkim-signature;
        bh=An701XOmG6uy2lLHRnC0y8Dcm9gvETqGcrXiAtp/vYs=;
        fh=g+uO32pvvr1R7LNtt0/9eeHhqWD/zkfwJLSUnj0TFjE=;
        b=ojieug6J11v+7kKjWg84RU3ebiDozMIktmY1mjpFtSV3NxkqKzCkXxW+aDRW7O74Zt
         1GBtTLE2Oo5RowCSjQo13/rkZroH0FwLzI3EGk6Lk1zVwSMAQoaVOxi5QZJBPzXyL778
         toAqPwSTQWE3u9+Oa6xl7QyltX4eRk6gYt/8ORIzMLJg9nlEMSv1JZ7LLpvJYdSBVIic
         rXvcp1JQC5CaLj6Rq643j96HRGzEFnBLHh8yhETIJyrJpB2iKyATou2wXnRfsccGI/Qc
         eGm86PZkIUxkKL3hOdXJqPpWLcpfuxuUuyzrkcCkr5H6PaTHCeSDdrK9mYKURdAr52fw
         vqVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994743; x=1796599543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=An701XOmG6uy2lLHRnC0y8Dcm9gvETqGcrXiAtp/vYs=;
        b=cpH1/UUDff5X0uPX6DISuNNu+Mm5MCQT7Fn6KJyuNlzvQV8j8xzNg6EE5y0ZDAWNGQ
         dh4LdMwhH5TrMyU5OXli8h/ki20EGJI3D84WEwzj/2TBa6YRxMZkV7PuXWEn6inczuMP
         7ct4o0MB/AzbzEKY6wmcy+Tjx6a355sGNcGjjt6zDAXz2zbn73h5kFXdY7j7GFkNc3TV
         03xhCs49EB7Z8BFEtcJRdZchUysWa83ORgDpL6/5yrbmV2JkzFeZ5NtuMdD425CQf1ep
         zA0sR4Vexfgw91jOUea8AxikDBW1u959bF0gqUkdQJoWluk3fPueCWLlLg10+0Wbso/1
         uedw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994743; x=1796599543;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=An701XOmG6uy2lLHRnC0y8Dcm9gvETqGcrXiAtp/vYs=;
        b=QCMoLZwWFIeb1r1KzxnWE7dF/nW9hSRQ6HtnZq2wVO12hs9IWTowGR2w+D1Swfggew
         0LseRwG+DMt2EwOD8a0C6vqqkL0rX77/OiZE5GzWzaG/K9FFNSyymmwN8Vy93J07DftO
         QC1WwmePVQ8FfRtKDYCL2d1kd4d3nM57UmrrZdU1Qete6pEaDGwEW4L5zBVlHLU8J7jq
         NtEMfWgHlf0cOKFMLQFwzQAFAcz3B2VD1h4IoAI2IuiXcEmVdBSVRolDEEKp1CnFnFxy
         UcjQdJ+GNQRqtLjmOIlpUGQetplMcKnJ6mC8yZY998t7hFFrjc1S0ShJiaDgdLa6MaxT
         wfEA==
X-Forwarded-Encrypted: i=1; AL+hErFFnzV3GnPDXlXTJR6zbGvyIewd6Z/4C27H8E5wlWGfwa3LEvA9elK1oOjnCTBNFiryzAL/x7LA+Jc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DGdMfdV855XLpWlaGjJbOESRtuXebiluC/K2Cyz9mRW4EAC5N
	NeLBfNvjfr/BFWKj7i/Ng9NmFQ+55HVxhu3mYqNnfkz/nWee6CXmuauXv1mhv4hPKxMzlX4cqHi
	TMkTpkaWtT7rznLE0pha4iV+by15yvhBhXj+d
X-Gm-Gg: AZFdTZf4AfJyzocSVTCVvKaeI7lFLdREn+E81q5mmzIYnI3b5IqUliqXh5EbCjoIenJ
	bERwEuaBgkHGEny9NXP325llcdnPoXXBinEUTKDafkRBMSF6V5x1b6kBgK+Cj0KHoUvIRdhoQRT
	IOpIjuu/e1Xd53zUDTsSnNJKkMjoUfyP41wJaX4EnL+olbt6ATn2u+Yj0WKXPB4MOyczfuztdCB
	9Gmo/tpx2oukiMHJunrHAlHTVybrUbAW3YKkDOrWGDQJ6jdf3zxx/peZTeiUXtZgcjbxXhSQw+S
	Vtny6hojQOgC8a6mIKBaaR7bVGdO+0uKPKIvLa5ORCwjIr5HrFqy3WLWu18iq+//zV0Um+xMRTB
	NMtxF9fwTAegBXjg/9M4quy6GueV0qKnYl16WbXZBbftdxnYtr1rGC1VKEQagVqpeBl7EZOq9eX
	D1qykM3WqVBKSQ1aKzJGNpkgU41ZYfXNZAjHuQmZS/2OIaf7xDSJD8oRtxND30HfG4br/fs95w5
	w==
X-Received: by 2002:a05:6512:61aa:b0:5c1:4dbb:9fbe with SMTP id
 2adb3069b0e04-5c1bc806a4emr8686773e87.47.1795994742956; Sun, 29 Nov 2026
 15:25:42 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bug-222345-41252@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222345-41252@https.bugzilla.kernel.org/>
Reply-To: bjorn@helgaas.com
From: Bjorn Helgaas <bjorn.helgaas@gmail.com>
Date: Sun, 29 Nov 2026 17:25:30 -0600
X-Gm-Features: Aa3M54pAM0Iutph8XbIWS3XTvTwytJ0TpMNu-b5JBaihE1DGaWzgrmtx1Z1ITxs
Message-ID: <CABhMZUW75FuU4cYQ8qeWYv-An2_gi+gysb2UwRaSrEkMrzrtNQ@mail.gmail.com>
Subject: Fwd: [Bug 222345] New: [REGRESSION] PCI: bridge window sized as plain
 sum of children loses NVMe/NIC/GPU behind chipset bridge on X670E (6.12 OK,
 7.3 broken)
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	linux-pci@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[reporter in bcc]

Reporter believes this regression is caused by 3958bf16e2fe ("PCI:
Stop over-estimating bridge window size")

---------- Forwarded message ---------
From: <bugzilla-daemon@kernel.org>
Date: Sat, Nov 28, 2026 at 9:04=E2=80=AFPM
Subject: [Bug 222345] New: [REGRESSION] PCI: bridge window sized as
plain sum of children loses NVMe/NIC/GPU behind chipset bridge on
X670E (6.12 OK, 7.3 broken)
To: <bjorn@helgaas.com>


https://bugzilla.kernel.org/show_bug.cgi?id=3D222345

            Bug ID: 222345
           Summary: [REGRESSION] PCI: bridge window sized as plain sum of
                    children loses NVMe/NIC/GPU behind chipset bridge on
                    X670E (6.12 OK, 7.3 broken)
           Product: Drivers
           Version: 2.5
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: blocking
          Priority: P3
         Component: PCI
          Assignee: drivers_pci@kernel-bugs.osdl.org
          Reporter: bloodviri@gmail.com
        Regression: No

Created attachment 311619
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311619&action=3Dedit
dmesg logs for the X670E PCI bridge window regression (broken, pci=3Dreallo=
c,
acpi_enforce_resources=3Dlax, v5-gap-fixed) plus the diagnostic patch and f=
ull
report text; see README.txt inside the archive

Summary
-------

Since the bridge window sizing change in 3958bf16e2fe ("PCI: Stop
over-estimating bridge window size"), the memory window of root port
0000:00:02.1 on this X670E system is sized to exactly the sum of its
child windows (41 MiB) instead of being rounded up to the head
alignment (56 MiB on 6.12).  The second child branch (04:08.0, which
carries GPU4, a network controller, the root NVMe, USB 3.2 and SATA)
then no longer fits and all devices below it fail to get resources.
On 6.12.117 the same topology works.

The 41 MiB window is exactly the sum of the two child windows, so the
allocation succeeds only if the children can be packed back to back.
At least one child is a composite (non power of two) window, so that
packing is not always possible, and the window is not grown by any gap.

Environment
-----------

  Mainboard:  AMD X670E chipset, Ryzen 9 7900X
  GPUs:       4 x NVIDIA RTX 3090
  Distro:     Manjaro, kernel 7.3.4-3-MANJARO (vanilla 7.3.4)
  Working:    6.12.117, same machine, same BIOS settings

PCI topology (relevant part):

  0000:00:02.1  root port
    0000:03:00.0  bridge
      0000:04:00.0  bridge -> GPU3
      0000:04:08.0  bridge -> GPU4, NIC, NVMe (Samsung 980 PRO, root
                    filesystem), USB 3.2 xHCI, SATA AHCI

Observed behaviour (7.3.4)
---------------------------

  pci 0000:00:02.1: bridge window [mem 0xd8000000-0xdb4fffff]: can't claim;
address conflict with AMDIF031:00 [mem 0xd9200000-0xd9200fff]
  pci 0000:00:02.1: bridge window [mem 0xf2000000-0xf48fffff]: assigned
  pci 0000:04:08.0: bridge window [mem size 0x01500000]: can't assign; no s=
pace
  pci 0000:0b:00.0: BAR 0 [mem size 0x00004000 64bit]: can't assign; no spa=
ce
  nvme 0000:0b:00.0: error -ENODEV: probe failed

  The window at 0xf2000000 is 0x02900000 (41 MiB).  The child window
  of 04:08.0 needs 0x01500000 (21 MiB).

Expected behaviour (6.12.117, same machine)
-------------------------------------------

  pci 0000:00:02.1: bridge window [mem 0xf2000000-0xf57fffff]: assigned

  i.e. 0x03800000 (56 MiB).  All four GPUs, the NVMe, the NIC, USB and
  SATA get resources and the system boots normally.

The "can't claim; address conflict with AMDIF031:00" line is also
present on 6.12 and is non-fatal there (firmware SSDT declares a
Memory32Fixed _CRS inside the firmware-assigned window).  The
regression is in the re-assignment step that follows, not in the
conflict itself.

Suspected cause
---------------

drivers/pci/setup-bus.c, pbus_size_mem() in 7.3.4:

        win_align =3D pci_min_window_alignment(bus, b_res->flags);
        min_align =3D calculate_head_align(aligns, max_order);
        min_align =3D max(min_align, win_align);
        size0 =3D calculate_memsize(size, realloc_head ? 0 : add_size,
                                  0, win_align);
        ...
        resource_set_range(b_res, min_align, size0);

The window *start* is aligned to min_align (head alignment), but the
window *size* is only aligned to win_align, which is 1 MiB.  Up to
3958bf16e2fe the size was passed min_align:

        -       size0 =3D calculate_memsize(size, min_size, 0, 0, old_size,
min_align);
        +       size0 =3D calculate_memsize(size, min_size, 0, 0, old_size,
win_align);

so the room needed to place children that cannot be packed gaplessly
is no longer reserved.  Here that room is 41 MiB -> 56 MiB.

calculate_head_align() (introduced by bc75c8e50711, "PCI: Rewrite
bridge window head alignment function") guarantees a gapless layout
only when the children can be placed back to back in decreasing
alignment order.  At least one child window on bus 03 (04:08.0, 21 MiB)
is a composite size, so back-to-back placement is not possible and the
window needs an explicit gap.  The window size is not grown by such a
gap, so the second child is left without space.

Verification of the diagnosis
-----------------------------

Passing min_align instead of win_align to both calculate_memsize()
calls in pbus_size_mem() (i.e. restoring the 6.12 argument) and
rebuilding 7.3.4 makes the root port window 96 MiB; every device below
it, and all four GPUs, get resources and the system boots.  This is
only a diagnostic, not a proposed upstream fix, because padding the
window up to min_align can waste a lot of address space when min_align
is large.

Already tried, no effect
------------------------

  pci=3Drealloc, pci=3Dnocrs, pci=3Dbig_root_window,
  acpi_enforce_resources=3Dlax, module_blacklist=3Dgpio_amdpt,
  Above 4G decoding on/off, ReBAR on/off.

Related reports and current upstream state
------------------------------------------

I could not find an existing report for this exact setup.  The closest
ones are:

  https://bugzilla.kernel.org/show_bug.cgi?id=3D221493
    X870E, same AMDIF031 conflict at 00:02.1, 6.12 OK / 6.18 broken.
    Resolved as CODE_FIX by the 10-patch series whose central patch is
    9036bd0efcb6 ("PCI: Align head space better").  Note that 7.3.4
    already contains that fix, so this is a further case that the
    head-space relocation does not cover: the window itself is too
    small, and relocating the remainder inside it cannot help.

  https://bugzilla.kernel.org/show_bug.cgi?id=3D221205
    "pci=3Drealloc fails on 6.18.16 and 6.19.6", traced to
    3958bf16e2fe as well.


https://lore.kernel.org/linux-pci/a5f23340-2b84-4734-be11-f5a97c188195@app.=
fastmail.com/
    [REGRESSION] amdgpu with Thunderbolt eGPU bracket fails since new
    bridge window alignment calculation code, bisected to 3958bf16e2fe
    (b855d99 in 6.18.y).

  https://lore.kernel.org/linux-pci/20261108015109.65207-1-doug@calobrisi.c=
om/
    Test of "[PATCH v5 00/14] PCI: Resource placement algorithm fixes"
    on v7.4-rc1 with four R9700s and two RTX 3090s: unpatched, the
    switch window is sized as the plain sum of its child windows and
    GPUs lose BARs; with v5 everything is assigned.

Mainline as of v7.4-rc4 (drivers/pci/setup-bus.c is byte-identical to
v7.3.4 here) still passes win_align, so the window is still sized as
the plain sum.  The fix appears to be patch 13/14 of the v5 series,
"PCI: Fix composite resource sizing" (Fixes: 9036bd0efcb6), which adds
a gap to the window size returned by pbus_size_mem() (__pbus_size_mem()
after the refactoring done earlier in that series):

        -       return ALIGN(max(winsize, min_size), win_align);
        +       return ALIGN(max(winsize + gap, min_size), win_align);

Series and patch (links):

  [PATCH v5 00/14] PCI: Resource placement algorithm fixes
  Ilpo J=C3=A4rvinen, 2026-11-06

https://lore.kernel.org/linux-pci/20261106134341.39493-1-ilpo.jarvinen@linu=
x.intel.com/

  [PATCH v5 13/14] PCI: Fix composite resource sizing

https://lore.kernel.org/linux-pci/20261106134341.39493-14-ilpo.jarvinen@lin=
ux.intel.com/

  (mirror, if the above is unreachable:

https://lore-kernel.gnuweeb.org/linux-pci/20261106134341.39493-14-ilpo.jarv=
inen@linux.intel.com/raw
)

Question
--------

Is the failure above the case that "PCI: Fix composite resource
sizing" is meant to cover?

Test result
-----------

I backported the gap calculation of patch 13/14
(https://lore.kernel.org/linux-pci/20261106134341.39493-14-ilpo.jarvinen@li=
nux.intel.com/)
to the pre-refactoring shape of pbus_size_mem() as found in v7.3.4 (the
series itself does not apply there because __pbus_size_mem() only exists
after patches 10-12 of the series).  With that change alone on top of
v7.3.4:

  pci 0000:00:02.1: bridge window [mem 0x40000000-0x452fffff]: assigned

  i.e. 0x05300000 (83 MiB) instead of 41 MiB, and everything below it
  is assigned:

  pci 0000:04:08.0: bridge window [mem 0x41c00000-0x43ffffff]: assigned
  pci 0000:0b:00.0: BAR 0 [mem 0x41d00000-0x41d03fff 64bit]: assigned
  nvme nvme1: pci function 0000:0b:00.0        (no -ENODEV)

  All four RTX 3090s enumerate, all three NVMe SSDs probe, the system
  boots to a working desktop.  The window is 83 MiB, i.e. smaller than
  the 96 MiB obtained by reverting to the pre-3958bf16e2fe argument,
  which confirms that the gap is sized to the actual packing loss
  rather than rounded up to min_align.

So the v5 approach fixes this case.  I am happy to test the actual v5
series on this machine (4 x RTX 3090 behind a chipset bridge, root
NVMe on the affected branch) and report back with a Tested-by if it
holds.

If not, I can provide full dmesg with dyndbg=3D"file drivers/pci/*.c +p"
and /proc/iomem for both 6.12.117 and 7.3.4.

Thanks,
<Alex>

--
You are receiving this mail because:
You are watching the assignee of the bug.
