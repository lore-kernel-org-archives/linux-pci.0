Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354916;
	b=QVFNOpYmevaWXk7L2KTvXATAgb1+uGSjIl7yI/ZjJd606pciHxIK8cPpiJtMvS2YjBNx
	 1eGOCc+TjLSbfgMdYO6eiK5bQS99yQupO6Z7PkdZ9NmVu1pJtKEH5aTNoTkIGG9b098Lp
	 RVNfU5wVQS4HxbjdIqTBCt3ixPjgRtOxiurC7UNKNfsBB/4s4bVFEN3BLqqTdcljey+9P
	 pTtmuasmgw2sXDGPzXOBaLA4ZNp3D4J3zHZsT7A6++Ekp0F7klf37HshxZ9rU26wphpS5
	 HG/G6xQpyzlLrntaT/7uTkDEVgY7DBt9HJBPGymNvg+3ZEuKOQdGECrDOolFAORbscg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
	b=yRnGcLLCVrJCZkalH45ML3rwxmY9AuAYoZIrmVvX5v/FuBftHGPEIMbHcn32bDu724Hv
	 U4fhNaY2w0nmutC2h/RYTo11De/xfdWnPypC8C0DFhXaKoLFKJ3MkeFQZgBnnp37Xtg+W
	 VskGHbV2nJLOAU2bl7uYGwZkLIJJJLwwEOUZZUVGfICbwivIR+GLvRUNjT2KmAam55gU3
	 apHP6zdksf1DWfFpCT/MDvTuFE3udeLxQjcQchL5UOIgHv3B7fhYux/H/05vpXhofqP4d
	 kb3EoAlvcrBySoZZIgIvRSqaXnxA8KTR6NpJi2mTtd8tTM/HmDsr4+rd5B6YFgNUd5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEARuXOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12777606A321
	for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 17:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12777606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEARuXOI
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso8987521fa.1
        for <linux-pci@vger.kernel.org>; Tue, 15 Dec 2026 09:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354914; cv=none;
        d=google.com; s=arc-20260327;
        b=N3/lNc/LkvOyEdSxJspV6A2CYwcK7a+R90Fi+kgzRtCSZhDBXoGLpttFo5htYckAaH
         vWoaEDHjB/HwJavVNnyC/54Rze3AS8JfVj/NOCbsI8KjJjsXQHrPC9rEg+ypnOblPy0I
         snDi73eLfpufgojp3EpaZID7x97Hl75PWAJFm8J+wfs823cPhaNyL5b8oLFVLJJj0/xu
         gzID8Yf4091I4UDzvlaeKhpcUyBkQqmSX26Xlyu0az8h9KDZWCnL8Eg7iFNHuP84ADdh
         a4oQBTEZ3294kIJHKW++u5GovcOdWskStIblIwzuDMpbHCTUPJkl0nuupgSVkE1f0x/g
         TRRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
        fh=YVwQg0QpL4ON+yfLQn53wQAOfKJHILzku2Yykaj8rlo=;
        b=GM54fAL2hx6pQU3202uV6VkTSaTG3V7s4liEMazmfBVqMvlx5LQHKmmFsABVelL2VZ
         e9K8/IhPVI+n78vgxjc2+m1qxC7ZFeYbAZ0dO1Mppum+lP/mLYUGFBYwYrIMd7uuHAWx
         k+NYGwVmKGpBCN6KKT6dqCLOUkifFRb+2m/3NcS8OQQv3wP5BazAtBbuq0IH8oNtDpBb
         WDvTSCuCWGRtsPqkpUD931x4Y2SQRK5W1Em9P68fq+IjbwQpnGR/Yf2XdDFlmkcOQWT1
         +ZDjm6LD0A0md4SPBqudYDef4/SaBoZ2/TKJOHGLPIxDaaU4oWntFb8fnLNnDdBK7o2I
         c47g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354914; x=1797959714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
        b=sEARuXOIX+HPruEdbDIFyO5QQnuK2NKbQS12rXCVlRB5jWAlvE6GKWl3S90reUiF9/
         Vmrfbmoa9bsTKD1uTSEEmm1SFxEhVEwz1Qo0zRissNXWvllsBx9MIgCaOdM+5PNKo77O
         rvnKg37Rk14j7nOqv2Zj0NWxNq2KAmorFNy/ntDdaA4gr5LlUywZ24MsRr0vxZ/Och7b
         4dsX9bc6kCfspJpYJEo0cX6UQ1NYGmbAxc/tPjIIDcKaMzAlfS+YE3O76QlQMg+vVj52
         llvWClMLFy6JUb0qK0PjeLMGEY2ssnzA2jA0PEVxbF0WwX9CKECjJpv8j0ujWArggqhF
         3VtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354914; x=1797959714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr8DFvlST0FbF140ztfGu8RwzLAj/P4mC6FfpdDQItA=;
        b=h/2mJr3zhCNfcBRjeLqZX7Xyxsw8UCJ7cCeMMNnf0KfTDVFi5B6+/nSk3ETEWTH7Dl
         ZVfQdSglo59YhFOuD7mEFA+GMXu5W2O+lmwZftemjVcZXaWElf2QsdluMMD/8IRmJ6BI
         EuidEBktb5slsMo5cIFObvWcPgD3JLMnvooP/ErB1sHbJnJMD4LHCHid+9g+RaW9COph
         HDU8LZqo9kj9Qzs7uMqFwy/0VnjnOpeBC2nwIIrwb9dPrr50ZjiNB7NFLHQxgoGiOtZu
         6ePIC60ZfOauEdMeaUCmZV1KcUWAyu7vTmzQNRWt+B2S7rIjIx5PDbIkB9Nt9dHl5pln
         ltyA==
X-Gm-Message-State: AB4q+uGP+FgXxrPdw1dLDKOgbzG0Ci8767UfEoJOQCJflfT36XYRq7bc
	5NgQHiZqQxVncbZGbp9r7W00zhWL3BwxgD+xzpkZfg9MuEC63WQBeMUNP0LHn7DxQUgRZgGHYdt
	GnBux9PbwCDRkHeV+Cl/y3od++te0TdKR0g==
X-Gm-Gg: AZFdTZePn/FFyQTsm6GvPoyC7lO6tJU8BrWAE5K8QCPx9fGxO11XEn+015thCOkBj4g
	twCufW71Go1eK9qwmrXpyh2qekKcRie5Tz+7w+u/5tX/estx/trxXB7YYdJOV3ITWMin1K+gAxT
	y8UqznTka15x+Kn3mJap4qecNrDJfWd9krxUCPrxewU5ARjrSZVU8goy63gQo7fNIzDq4TFsN68
	Z9VHrnBWG8BGaMeM0E5tCmNqT7xz98YQlyPiKWFRTN/FVPElUCmThpS3Q43HjO4W1+sn7AzhrTh
	yvuindkLfzd8QogW3IrEyMObhpWHJs16WO4al/GPKm+YXFKB84ez4z9pDBWBLo8+BQotg5E3o+N
	H13SFE8QLiP9n0m/zXQcy1jBrSkgXOl0WYoczOaaEFT+Rmue/7wzspChChCiOcK+aDrJEozrx5i
	t+b8BI/vpHwb2sdk/VuchkdIOKuGF8dbQUdenWR7qGJ9FzgIYhoHQIyLPwCUQtWngNMHzFNAMbB
	R2VAArbxClu5buWWo7yIXs=
X-Received: by 2002:a05:6512:3355:b0:5c3:3b88:33bb with SMTP id
 2adb3069b0e04-5c5184850bemr2997218e87.4.1797354913748; Tue, 15 Dec 2026
 09:15:13 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <bug-222432-41252@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222432-41252@https.bugzilla.kernel.org/>
Reply-To: bjorn@helgaas.com
From: Bjorn Helgaas <bjorn.helgaas@gmail.com>
Date: Tue, 15 Dec 2026 11:15:02 -0600
X-Gm-Features: Aa3M54oRyp9VDGygQMiy0fgOA3i46YGGRaXg-Qzpf8b10Wezb9VpCeTmgsTRiMw
Message-ID: <CABhMZUX2Dpk_DXMiSxRNaCgBbYXYb5GOUVheP09L1oTHk=ZnHQ@mail.gmail.com>
Subject: Fwd: [Bug 222432] New: Lenovo Thunderbolt 5 dock disconnect leaves
 JHL9480 bridges registered in D3cold
To: Linux PCI <linux-pci@vger.kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Mika Westerberg <westeri@kernel.org>, 
	Yehezkel Bernat <YehezkelShB@gmail.com>, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[+cc Thunderbolt folks, submitter in bcc]

---------- Forwarded message ---------
From: <bugzilla-daemon@kernel.org>
Date: Tue, Dec 15, 2026 at 11:00=E2=80=AFAM
Subject: [Bug 222432] New: Lenovo Thunderbolt 5 dock disconnect leaves
JHL9480 bridges registered in D3cold
To: <bjorn@helgaas.com>


https://bugzilla.kernel.org/show_bug.cgi?id=3D222432

            Bug ID: 222432
           Summary: Lenovo Thunderbolt 5 dock disconnect leaves JHL9480
                    bridges registered in D3cold
           Product: Drivers
           Version: 2.5
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: PCI
          Assignee: drivers_pci@kernel-bugs.osdl.org
          Reporter: nithinkr09@gmail.com
        Regression: No

Created attachment 311757
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311757&action=3Dedit
dock unplugs and the 25 D3cold errors logs

After the Thunderbolt driver logs that the dock disconnected, five PCI brid=
ges
from the dock stay in the PCI tree. They remain in D3cold with runtime PM
active. The kernel keeps logging that they are inaccessible, including hour=
s
later and across later suspends. Bolt shows the dock as disconnected.

This is distinct from bug 220216 and commit 299fad413367 ("PCI/PM: Skip
resuming to D0 if device is disconnected"). That fix skips the error only a=
fter
the device is already marked disconnected, and that bug was closed because =
the
bridge had been removed. Here the bridges are never removed, and the D3cold
error is still printed, so pci_dev_is_disconnected() did not cover this pat=
h.

Hardware:

=E2=80=A2 Samsung Galaxy Book2 Pro, product 950XED
=E2=80=A2 BIOS P11RGF.057.230404.ZQ, 2023-04-04
=E2=80=A2 Host port: 00:07.0 Intel Alder Lake-P Thunderbolt 4 Root Port [80=
86:466e]
=E2=80=A2 Dock: Lenovo ThinkPad Thunderbolt 5 Smart Dock 7500 - 40BA, USB4,=
 vendor
0x108, device 0x234d
=E2=80=A2 Stuck bridges, all Intel JHL9480 [8086:5786] (rev 85): 02:00.0, 0=
3:00.0,
03:01.0, 03:02.0, 03:03.0
=E2=80=A2 Each bridge: power state D3cold, runtime status active

Software:

=E2=80=A2 Ubuntu 26.04.1 LTS
=E2=80=A2 Linux 7.0.0-48-generic, SMP PREEMPT_DYNAMIC, built Wed Dec 2 13:1=
2:37 UTC
2026
=E2=80=A2 Command line includes pcie_aspm=3Doff, nvme_core.default_ps_max_l=
atency_us=3D0,
mem_sleep_default=3Dshallow

Steps:

1. Boot with the dock unplugged. The JHL9480 bridges are absent.
2. Plug in the dock. thunderbolt 0-1 enumerates the Lenovo dock and the fiv=
e
bridges appear.
3. Unplug the dock while the system is running.
4. Run boltctl list, lspci -nn | grep JHL9480, and journalctl -k | grep -E
'device disconnected|Unable to change power state'.

What happened this boot (2026-12-15, IST):

=E2=80=A2 06:32:57 dock connected: thunderbolt 0-1: Lenovo ThinkPad Thunder=
bolt 5 Smart
Dock 7500 - 40BA
=E2=80=A2 09:22:20 thunderbolt 0-1: device disconnected, then pcieport 0000=
:03:00.0:
Unable to change power state from D3hot to D0, device inaccessible
=E2=80=A2 09:50:30 dock connected again
=E2=80=A2 17:59:26 thunderbolt 0-1: device disconnected, then the same D3ho=
t error on
03:00.0
=E2=80=A2 17:59:48, 17:59:52, and 21:40:03, during later suspend and resume=
, D3cold
errors for 02:00.0 and 03:00.0 through 03:03.0
=E2=80=A2 21:56, 21:59, and 22:04, with the system awake and the dock still=
 unplugged,
further D3cold errors for 03:00.0

No pciehp Link Down or Card not present line was logged for these unplugs. =
At
report time boltctl shows the dock disconnected, and all five bridges are s=
till
in lspci.

Expected: unplug removes the dock's PCI bridges.

Workaround: echo 1 | sudo tee /sys/bus/pci/devices/0000:02:00.0/remove drop=
s
the leftover dock bridge without a reboot. The host port 00:07.0 must not b=
e
removed.

--
You are receiving this mail because:
You are watching the assignee of the bug.
