Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798738354;
	b=mtKqotdeVmJms4En+y2B688xEH6AxdditHBsRW573An44LgAxaU5oB/MKob8VaUkO9Sh
	 YzW+7xavEfUZEtnaWrQwz4k910DLCtaaZFkGA0dSdWtU42PBYVZJJ8djenLcLdjUEr1Ai
	 /StpEgPyNubDbcwEunSbmjM06UgjmkpzDVtVtuX7lh7JddYpsuoaDFsvG8TQVYTmdoPFo
	 dvuDReKLjpwm+hMY/AZkWgp4Ry5MHzC+q6HbkXs3oFslip5ivf3glfg9gh99wtxmAzlRr
	 IDP70D7u0NTKiod0h6R9sxVhvb5OhQoab/pY9i9Ythw0hUjPu3HCMI41uaPQ9qpLi9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
	b=F1867GrheZy1YhdY5C3I6fqX5Ol2fmRQWnHGrIwW34SBB8KAGeVUbw1oUiFe5BheZRrQ
	 chB1O6c6Q0qunbUEgLfefr2MkZ4RELEXfpNmNtFAb9BQBtcLv02h4nqAYSQcPwh3OqqPE
	 C12NUIfvtCkHOowXEGe6EcdWAABEhGkI7G1ub/kfnn1wAK3Kf14bP5kg3Yp66DXQXDpbq
	 2WOPx9j93dkuKfZYX+VkNXvVQqV/xfcfVjFyFwR85iSFIpD0nB/IH+rGnU9jEPl3UHUeY
	 TkvkWQ816YtqZ+29oM/w5c3vM400vnYP2m7pTp0U61r13yPc6bJ6D6o7VPBG8VNcrJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGn8tzC8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FF9606A31F
	for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 17:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0FF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGn8tzC8
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b8fd3018cbso70876317b3.3
        for <linux-pci@vger.kernel.org>; Thu, 31 Dec 2026 09:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798738353; cv=none;
        d=google.com; s=arc-20260327;
        b=FjV9cyq0rYbhRKwU8i0EqNT5Fk+2UFqI8FQO5ATq7FQSg4zRkqdQj3EpL9+xxYSeLy
         eQ3kCxetpcajEzsxHCg4mel55wQLyZZ/eHZJmOsy7djgaELSh6j4jgh55XIfJQ7wH5Qj
         CU+N3z8U7IdwhcuYfv9zS2Tcl+02la+f64RH3P+zqqVAlV5k0b4Mkw/beYCk6E1lZCFV
         h9HGtcErzvLuBVhhEZJmmF6PmBG4nQAdaItnEU13QcStxloNbZzygnXTk4Wjk0LOMXrt
         oXCu/9mF0e5t58PhB905yWI1+T8HOO1eRmo8Jf71ohFEdD2Rljbl4fvkyZC+hmd/my4v
         i08A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
        fh=VARzF2WxHiKCrFHo7UaOWZCXMCbaS+FoO78FqgT6juk=;
        b=K5twQ2gqYxdBR9W/Q/jO7sJ411iTrx4HVVYBpE/DORvIRCvmbhswub+CYmBhnTMd9d
         ijV8/adwKHX+P3Ktle0Q3SUd5rAvc2C6PlLnsJ/TAerG9tkJwdqmkKO33cfGUTH2brQR
         +3uyEkQq5CfD2GpC6KW8i27qQmJG02+DNokGFU6Fx2E/uzPavnokWSGJPE6nsF+8gdz0
         POQNWbuNfE7n/l5PG+/JBgcTqC280LLzibTD3tFD+ZYtZ0bK0M8rdx9WWioQqleR/zLa
         +OqxnaO3P7XBNeWP0VVQEap9rI5QVBjuhX1+ggYYadVHwL84ZjruXOcGfNaUVvyjMFDQ
         RvJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738353; x=1799343153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
        b=GGn8tzC8zhzpovPoIU/HyW44z66NC/IiVs2MFESsi5lag3DKts7V6yX90ch7kYF/cV
         K0VXcy+klIQGtb47m/oeAN0vGF4E15gtZ7a4iz/BjKisgHPTzmjFKTZw9hEywwKPO8yg
         saNBSp8A7vIn1KtKq243yCAX9wyx6aYCoKtNm9cEiIs8jQGvdfb7UVNL2wVXEAbTLzUn
         Y7yYBERHoYdlLTWVyyObjP3GO+lMKgbnK0pN4tHiQdh8ztqKwWFIywaiRN5ptlqCrRP8
         EbGYvRxwLn9vtOwJTdzYpuaNdqG6cDjUkQnZpSGMPcJZ7bo5fmFi1HrS2J/OJfRwDjzZ
         zyGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738353; x=1799343153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EM40kJweXVYXJg3bjmgJOLqh7X9yBsosQwBrP7KiBVg=;
        b=ofqtLwo8wkUjdmiBEGyndS1iUHr1pEvcn/Smvx+EzwXwMcpCwtaNQz9bWnrGwjA7yk
         jtpkrbl4jcpDbGDlkDtjRKDVd20psBZ/Nr7L0V7wlaAB//KITJ72T/sMe0MjOkgEFUe4
         9ULk0GQOC7/zlgyW+v1VfnhpEhZOZaSorZM4FV9XfcIllWhz4TqroA/NHhyPwX9DphVk
         mf0VymNoZIg66/QCNFF9vg+wyczwy7oTvAkxa6iTG9tyBhXbPwmgaA1F4R3LaJFSGqKO
         wr2MjHSw+AfkTkvERcg8JnStPbErgb0StD7hxr55u1rW2xivDKFdb6ROyleCBqchdQe6
         0GgQ==
X-Forwarded-Encrypted: i=1; AL+hErG0DvQ6J4O0MKDXz4kGpc4uVqeG5kgjqyDxiGCSGC75+1QZ3dTyE2cR/290MO9JzyWgoL5Wuiza9+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmWz4baJhLLDoujWwxNqQTgrDcuwdQzDmoHAdUw2UctHAq0XHT
	yy5K36gWnTDqRdfPUd77I4bNYwdd0l1OhiBF9qmVpstUFQ1B8MjcVM+hXs1RCUybkbkIi7i1Ket
	Gr2bChhJw4dzoDjFTZ7G9ENnkT5790G0=
X-Gm-Gg: AZFdTZenz4RIAyRdGrENqowxj79J5iqwp3lPf2K40Srg15VF2hmRvpj652G3iKXDv3M
	yizp3IHRKBTDh424IK/2RFq44Ek2fYQXlBtE684F97uum18S4I3QjlI8cXwwC6y+ViHekHwW07N
	ETzjxWjnlULQa5jXtJxqhezbbaSF77N89zx/RIxO0eLqqR4g2P/jxHVR7GHKYd1MGVmAgdj3IMM
	idZeAZBZ9UKtCoXthNiA7ydL8Imdiuf0rJZH6V+/Sq4XTRWus1YSEn7SZsBIFSZMszR1cj4XR4a
	LrIImvIepGNPR0+LETTLU3yUK6rdzrRDVZMbFrFdzNb40QiebVmGFitABBgU0N7W4zc5eXCytE7
	HifYuhqJl6BSvw0H+KjewvbgBLl6VF0GtQVsnbUkYTYEFU0mfhIjB+BKsiig=
X-Received: by 2002:a05:690c:ec9:b0:8b4:dca4:56e7 with SMTP id
 00721157ae682-8b91935361bmr100193187b3.45.1798738352694; Thu, 31 Dec 2026
 09:32:32 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+4QHAwQMesW7cseYkESyOZB=EQWS99DX2eNq4xa-VrUkwtXYw@mail.gmail.com>
 <20261206234720.GA1295860@bhelgaas>
In-Reply-To: <20261206234720.GA1295860@bhelgaas>
From: Seth Coulter <seth.coulter5@gmail.com>
Date: Thu, 31 Dec 2026 12:32:21 -0500
X-Gm-Features: Aa3M54ph4ROBxg_ipsRz4hMiYzAfQRWmKQISZLfqN6JILp_hwk4o3hJBINRu0w4
Message-ID: <CA+4QHAzQjF+a921RPL3F3cE2zw=4+BQDCUR-AhERw_YsmvLzvA@mail.gmail.com>
Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG Flow Z13 laptop/tablet
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>, 
	Adrian Hunter <adrian.hunter@intel.com>, Bjorn Helgaas <bhelgaas@google.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, "Maciej W. Rozycki" <macro@orcam.me.uk>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian, Ben,

I found a second GL9755 failure on the same machine (ROG Flow Z13
GZ301ZE). This one happens at boot, with no suspend involved.

It is intermittent: 4 of the last 39 boots in my journal.

  2026-12-21  7.3.4-arch1-2   previous session: power off
  2026-12-23  7.3.9-arch1-1   previous session: power off
  2026-12-27  7.3.9-arch1-1   previous session: power off
  2026-12-31  7.3.11-arch1-2  previous session: reboot

The following boot was fine each time.

From the Dec 31 failure:

  0.574  pci 0000:31:00.0: [17a0:9755] type 00 class 0x080501
  1.013  sdhci-pci 0000:31:00.0: SDHCI controller found [17a0:9755] (rev 1)
  1.013  sdhci-pci 0000:31:00.0: enabling device (0000 -> 0002)
  1.169  mmc0: Reset 0x1 never completed.

The SDHCI registers then read as all ones. Unlike the resume failure,
I see no "retraining failed" message from the root port in that boot.
The "enabling device" line appears only in the Dec 31 failure, not in
the other three.

I restored my d3cold_allowed=3D0 udev rule after the Dec 4 test, and it
is active now. BIOS is at defaults, except VMD disabled. The kernel is
tainted by the NVIDIA driver.

I have not captured the lspci config space in this state yet. I will do
that the next time it happens. Is there anything else you would like me
to collect then? I can also send full logs or test patches.

Thanks,
Seth

On Sun, Dec 6, 2026 at 6:47=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> w=
rote:
>
> [+cc Maciej because I see "retraining failed" below]
>
> On Fri, Dec 04, 2026 at 01:20:37AM -0500, Seth Coulter wrote:
> > Hi Ben,
> >
> > Thanks for looking at this. Everything you asked for is attached to:
> >
> >   https://bugzilla.kernel.org/show_bug.cgi?id=3D222380
> >
> > It was collected from a fresh boot with BIOS defaults, except Intel VMD=
,
> > which must be disabled for Linux to see the NVMe drive. My D3cold
> > workaround (udev rule setting d3cold_allowed=3D0 on 31:00.0) was disabl=
ed.
> > BDFs matched (GL9755: 31:00.0, Root Port: 00:1c.0). The acpidump has th=
e
> > MSDM table removed. Kernel 7.3.4-arch1-2, BIOS GZ301ZE.321.
> >
> > I also reproduced the failure in that same boot with an SD card
> > inserted (s2idle) and captured the before/after state. On resume:
> >
> >   pcieport 0000:00:1c.0: broken device, retraining non-functional
> > downstream link at 2.5GT/s
> >   pcieport 0000:00:1c.0: retraining failed
> >   pcieport 0000:00:1c.0: Data Link Layer Link Active not set in 100 mse=
c
> >   mmc0: enable PCI MSI failed, error=3D-22
> >   sdhci-pci 0000:31:00.0: PM: dpm_run_callback(): pci_pm_resume returns=
 -22
> >
> > After that every SDHCI register reads 0xffffffff, and the GL9755 config
> > space also reads all 0xff. Root port LnkSta goes from 5GT/s DLActive+
> > before suspend to 2.5GT/s DLActive- after resume. With D3cold blocked
> > the reader survives resume normally.
> >
> > Two other notes, possibly unrelated:
> > - "mmc0: Card is consuming too much power!" appears when the card is
> >   inserted, but the card still works.
> > - The kernel is tainted (OE) by the NVIDIA proprietary driver, which
> >   logs a flip-timeout warning during suspend. I can retest without it
> >   if that would help.
> >
> > Files in the tarball:
> >   Fresh boot:   gl9755_nnvvv.txt, gl9755_cfg_space.txt (after setpci
> >                 800.l=3D1), rootport_nnvvv.txt, rootport_cfg_space.txt,
> >                 pcie_topology.txt, acpidump.out, kernel_bios_version.tx=
t
> >   After resume: after_resume_journal_kernel.txt, after_resume_dmesg.txt=
,
> >                 gl9755_after_resume_nnvvv.txt,
> >                 gl9755_after_resume_cfg_space.txt,
> >                 rootport_after_resume_nnvvv.txt,
> >                 before_suspend_lsblk.txt, after_resume_lsblk.txt
> >
> > Happy to collect anything else or test patches.
> >
> > Thanks,
> > Seth Coulter
> >
> > On Thu, Dec 3, 2026 at 8:20=E2=80=AFPM BenChuang[=E8=8E=8A=E6=99=BA=E9=
=87=8F]
> > <Ben.Chuang@genesyslogic.com.tw> wrote:
> > >
> > >
> > > Hi Seth,
> > >
> > > > -----Original Message-----
> > > > From: Adrian Hunter <adrian.hunter@intel.com>
> > > > Sent: Monday, November 30, 2026 12:30 AM
> > > > To: Seth Coulter <seth.coulter5@gmail.com>; Bjorn Helgaas <bhelgaas=
@google.com>; Ilpo J=C3=A4rvinen
> > > > <ilpo.jarvinen@linux.intel.com>; BenChuang[=E8=8E=8A=E6=99=BA=E9=87=
=8F] <Ben.Chuang@genesyslogic.com.tw>
> > > > Cc: Ulf Hansson <ulf.hansson@linaro.org>; linux-pci@vger.kernel.org=
; linux-mmc@vger.kernel.org
> > > > Subject: Re: mmc: sdhci-pci-gli: GL9755 fails after resume on ROG F=
low Z13 laptop/tablet
> > > >
> > > > + Ben
> > > >
> > > > On 16/11/2026 23:10, Seth Coulter wrote:
> > > > > SUMMARY
> > > > > sd card reader fail to function after wake,fix blocking D3cold
> > > > >
> > > > > Possibly same as (2024, unresolved)
> > > > >
> > > > https://lore.kernel.org/r/CAKfmkPK+T0887-uQORxOzb
> > > > cz-ZxBY%2BwKLYPRoiQiUfNhffQBEg%40mail.gmail.com&data=3D05%7C02%7Cbe=
n.chuang%40genesyslogic.com.tw%7C3ae3656
> > > > e1e584b97737808df4e36027c%7C4e753840bf6b40a19645185818deeb52%7C0%7C=
0%7C639315666036079550%7CUnknown
> > > > %7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJX=
aW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3
> > > > D%7C0%7C%7C%7C&sdata=3DXnK%2BZxQAPnKupmj72J0K%2FfhyxHM2vBO2K81K%2FO=
iwGbA%3D&reserved=3D0
> > > > >
> > > > > HARDWARE
> > > > > Laptop=3DROG Flow Z13 GZ301ZE_GZ301ZE
> > > > > BIOS=3DGZ301ZE.321-04/17/2025
> > > > > Chip=3DGL9755. ID 17a0:9755.
> > > > >
> > > > > DISTRO
> > > > > Arch Linux
> > > > >
> > > > > KERNEL
> > > > > Versions used=3D7.2.14-arch1-1, 7.3.4-arch1-1, 7.3.4-arch1-2
> > > > >
> > > > >
> > > > > PROBLEM
> > > > > When=3D waking from sleep.
> > > > > Sleep mode=3Ds2idle
> > > > > Reader after fix=3DNo errors after d3cold rule change + card read=
 after
> > > > > wake 42MB/s
> > > > > Log=3Dlink retraining fails, registers read 0xffffffff
> > > > > Frequency=3D3/3 in controlled test 4/5 earlier
> > > > >
> > > > > REPRODUCE
> > > > > Default settings.
> > > > > 1.Boot
> > > > > 2.systemctl suspend
> > > > > 3.Wake(enter or spacebar)
> > > > > 4."sudo journalctl -b -k -g 'retraining failed|regulator output d=
id
> > > > > not become stable'"
> > > > > Expected=3Dno errors. Reader still works
> > > > > Actual=3Dlink retraining fails registers read 0xffffffff. ~30 sec=
onds of retries.
> > > > >
> > > > > TESTS
> > > > > L1.2 off? Fixed? No. 3/3 failed.
> > > > > D3cold off? Fixed? Yes. 6/6 clean.
> > > > > Long sleep tested? Yes. 16 minutes.
> > > > >
> > > > > WORKAROUND
> > > > > udev rule=3DACTION=3D=3D"add", SUBSYSTEM=3D=3D"pci", ATTR{vendor}=
=3D=3D"0x17a0",
> > > > > ATTR{device}=3D=3D"0x9755", ATTR{d3cold_allowed}=3D"0"
> > > > >
> > > > > ALSO SEEN
> > > > > Fails at boot=3Dsometimes
> > > > > Every boot:
> > > > >         pci 0000:31:00.0: calc_l12_pwron: Invalid T_PwrOn scale: =
3
> > > > >         pci 0000:00:1c.0: mask Replay Timer Timeout Correctable E=
rrors due to
> > > > >                         0000:31:00.0 hardware defect
> > > > >
> > > > > ATTACHED
> > > > > gl9755-lspci.txt
> > > > > rootport-lspci.txt
> > > > > resume-fail.txt
> > > > >
> > >
> > > This looks similar to the previously reported GL9750 issue.
> > >
> > > Could you collect the following information from a fresh boot with th=
e
> > > default ASUS ROG BIOS settings?
> > >
> > > The BDFs below are based on your logs (GL9755: 31:00.0, Root Port:
> > > 00:1c.0). If they are different on your system, please use the correc=
t
> > > values.
> > >
> > > GL9755
> > >
> > >     sudo lspci -s 31:00.0 -nnvvv > gl9755_nnvvv.txt
> > >     sudo setpci -s 31:00.0 800.l=3D1
> > >     sudo lspci -s 31:00.0 -xxxx > gl9755_cfg_space.txt
> > >
> > > Root Port
> > >
> > >     sudo lspci -s 00:1c.0 -nnvvv > rootport_nnvvv.txt
> > >     sudo lspci -s 00:1c.0 -xxxx > rootport_cfg_space.txt
> > >
> > > PCIe topology
> > >
> > >     sudo lspci -tv > pcie_topology.txt
> > >
> > > ACPI tables
> > >
> > >     sudo acpidump -o acpidump.out
> > >
> > > Best Regards,
> > > Ben Chuang
> > >
> > > > >
> > > > > AI used to help verify problem and find repair.
> > > > >
> > > > > Happy to test patches
> > > > >
> > > > > Seth Coulter
> > >
> > > ________________________________
> > >
> > > Genesys Logic Email Confidentiality Notice:
> > > This mail and any attachments may contain information that is confide=
ntial, proprietary, privileged or otherwise protected by law. The mail is i=
ntended solely for the named addressee (or a person responsible for deliver=
ing it to the addressee). If you are not the intended recipient of this mai=
l, you are not authorized to read, print, copy or disseminate this mail.
> > >
> > > If you have received this email in error, please notify us immediatel=
y by reply email and immediately delete this message and any attachments fr=
om your system. Please be noted that any unauthorized use, dissemination, d=
istribution or copying of this email is strictly prohibited.
> > > ________________________________
> > >
> > > Genesys Logic will participate in CES 2027 (January 6-9, 2027). Visit=
 our booth at 36123 in the South Hall 2, Las Vegas.
> > > ________________________________
