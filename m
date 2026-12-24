Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104273;
	b=ENkXKs6a9WR+0EgoJLOy8xOMX3pJ7sV1KEoarRIELTtqaJyrU1nn2HlvTBXSpD0FBK8J
	 uNIGlZitau6J0fdemBcOuWWsssvCwL5yyA1VaUYWiZEa1LYwzDTHSag9oixURAPvhYazB
	 qiJzXSPib6UBioQfqPpnvglmka8lSCeqpijN0lrJVvToZHrnkiiFW3fuYVwi8A7PesYzu
	 sasrStIwmOc/7Tc5kWHqefN+LzqlIUmfuD7sZEvVbwZtXj37Iu5P/572zeOdPiV8GLeaK
	 SSNc9v02AcAxg9hqaktXg88vhOxPIUl4HJhk4gWX9vw7Er5k1KV4TFMQCS0cyf6qEtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:References:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 Thread-Index:Content-Language:Disposition-Notification-To;
	bh=MEE0351ec/3fX2Qtra9P4phRCFFA9SvYpEvhQ03ZTu4=;
	b=twBMb7YEJXRzsKCCuXCs4CKZBv44iSGvLR5nzSxJyWwqOdvmDntJx/eHMmmEZBGxrYQM
	 x3KSRU6q0CVdOQaHfBf/50lT5Bl6MB68xPuI8oE/9oD522RaK89iZ8e0ueeLUzXxJe5u4
	 xOdhZK3SrbcK5LPKSqE3fuxr1/pxzzOIjwdeP3ETUSP7e1sPT8jI6hsRBPWfnFBmx+v6j
	 t1zSC7zO1AqHdwtQcVRIsqhWnK2pZhCwVvJFHnbjJvUmIEGt9VKH2jG5HnvuljKrGy4uN
	 nNTU60SzOIbVLO9FHwSjBf70HkXv6p0xopA0jtv453e9w62btHRy8GPtsKla9sHe/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4G+U0u0;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83CD606A320
	for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 09:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E83CD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4G+U0u0
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56074c14164so27503971cf.0
        for <linux-pci@vger.kernel.org>; Thu, 24 Dec 2026 01:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104271; x=1798709071; darn=vger.kernel.org;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:in-reply-to:references:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEE0351ec/3fX2Qtra9P4phRCFFA9SvYpEvhQ03ZTu4=;
        b=g4G+U0u0bcd0ZwL9WjZ9URZRIjltfCYXzqPHSjwMx/BEjEUt7unjP5+3K6YzNvqcR0
         oeWJZ/wRR4xu1Zr2ZyB4wdqsk3uws2/DMz0SM1b0tY/FMakdx2q50OVOaMqTYbpx/u5P
         +uWLkU3Y4j/F/gew08Ba11xJQ8DWvf63DZEsi9DKjDdiFHVQQWN1CWJzn8xiqnB+LH5+
         xCOe0gmliRTL/qFVuAAbELEn4oI2KY8Lq3Y/VFNzee4zuoXjmvFJGYd1DQ2OGXlQqddI
         Dxo4+zrZM/euoLDOEee1WYDOwCmhpOi7rUBYVRWux2hjULSEcb4QDlyY9q/O2HUCZ+6d
         fOcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104271; x=1798709071;
        h=disposition-notification-to:content-language:thread-index
         :content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:in-reply-to:references:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEE0351ec/3fX2Qtra9P4phRCFFA9SvYpEvhQ03ZTu4=;
        b=GrSTpdUcLzZhPpLX5evdlqSeyl6FIKqspg4DRLwZJWG9AeL1aFi1fk/f2tbbDAIJiD
         owleY3bLES9mARxaan+j+cHuW4kNv+cxdheA0UXGpDGQKgQX7gikv+7/2c44Sz2CYN8n
         GHjsO7S99hwINJs/5mM/HveGF7w/Vu5Kz58caexVUmHvkauI/Jf5Umead3U596Lr3Fs/
         J4XLN66xxP7rRvGZsvpPqfLYcFMZrKQXfVrkd+axPhH6g/gXlitdL7WqQsrsvsBkrovA
         cQsyzqeceEANCICHNZPO7Dqm8R8w0jwdD5YW6lFIYgzmsQ7Sx4taUNVE5kk5kVzKvZn6
         qHMw==
X-Forwarded-Encrypted: i=1; AL+hErFX10Hf3sd7qh4kq18FZp9cahULL/PIfsa9BZZ9n+uG+J5+U+2oNQNDnvit53sbpkDcQjccgNHM/hQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+IK3f738SfQsqTbXZXcW8i6iBb+flgPgGBKAYo11Y1GBp0mXw
	6GTtIqTAna//qeL47cvIscWdYkPj4GurokblthPyU6vC5q/v4LxryfIW
X-Gm-Gg: AZFdTZelFkwXBR7tGVNqWS3+RztseDRENvDruWyiTokXC5MgyPZpkhBqwhK205xJdVZ
	VgPMEi1FsJZDxszUdiI6mTrFv9bKgGSJVxaxMll1ANG+dazZtlWx1q86e3hCOddiRrC+vBGHUxI
	z82VAcDQbW0zkhvZd4DTHJhOSZDmK+yfdlvzVenGxh/VFnbx8Op7dquQt9dNfSqbVyfGWGqkSu8
	WtwUt2R2eo5BTuEZ/bHrMNdZ5/m1LfcNWPAFvJDhTJOG/cnlSyWfaaJWqfp77HMcyIKBH+VJwOk
	qmm8DdGCdswX8vrzvfKZgGJiQYnqtISo3RFq3cZPQOnSNKDLgQehaYIWixQE1kuVdSYBT74F2+a
	zCfDMslwxokUwVY2Q94JZQjKYL4yOP/n0QByIfFRbc9wL7k/biI8Cj6BtOltDIavBSNjUzQzel9
	OTbAcAq1pIIUnqjHWvdr24uVhB2EjCaT09Oaxx/BlypPzBx78DMi9JlLRnuyi1/ACyHFtcNmhgI
	i1gNz8+BwXBJwM4UfYX1lZ9YRHcSpi/sh3+CwT/x7ZHXKeMzr8wakEs3xQ+DAgABk25aEFr5A1/
	z1BXjHB/MXpcZ4l3y7nwN5rli77kxJAouDKSNE7pHlbNMqtq8uexOZKm/tA9tw4rSgRTGNZ2UE8
	m7fjDLXE4PJPUTJyNpjEy6/PH9g==
X-Received: by 2002:a05:622a:1a83:b0:55d:3669:e04e with SMTP id d75a77b69052e-5608f45de6emr132511831cf.22.1798104271607;
        Thu, 24 Dec 2026 01:24:31 -0800 (PST)
Received: from HEXAGON (pool-99-250-26-42.cpe.net.cable.rogers.com. [99.250.26.42])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm131854181cf.13.2026.12.24.01.24.29
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:24:31 -0800 (PST)
From: "Joe Curzone" <jcurzone@gmail.com>
To: "'Marco Sousa'" <marcomsousa@gmail.com>
Cc: <superm1@kernel.org>,
	<Alexander.Kovacs@amd.com>,
	<lukas@wunner.de>,
	<westeri@kernel.org>,
	<mika.westerberg@linux.intel.com>,
	<bhelgaas@google.com>,
	<rafael@kernel.org>,
	<Shyam-sundar.S-k@amd.com>,
	<linux-usb@vger.kernel.org>,
	<linux-pci@vger.kernel.org>,
	<linux-pm@vger.kernel.org>
References: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com> <CAHRsBfaCZtrPNnDrofBX2gHLiY0q2_f++_cwji5ZCTCja-7Y3w@mail.gmail.com>
In-Reply-To: <CAHRsBfaCZtrPNnDrofBX2gHLiY0q2_f++_cwji5ZCTCja-7Y3w@mail.gmail.com>
Subject: RE: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add causes D3cold->D0 failure and hard hang
Date: Thu, 24 Dec 2026 04:24:27 -0500
Message-ID: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAABlhsIB2+iFT6fIP+LruJG+AQAAAAA=@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQHrgog6JCGorIXmzzfVROCV0xRJYgLi409qtzj0qvA=
Content-Language: en-ca

Thanks for the suggested checks. With D3cold disabled on Strix Halo,
GPE 0x1A and the root port's wake count each increased by one. The
port stayed in D3hot with no PCI child for 60 s after I first saw
the router authorized. The shared PME/pciehp IRQ count did not move.

ASUS ProArt PX13, Ryzen AI Max+ 395, BIOS HN7306EAC.314
Debian 13.8, kernel 7.3.4+deb13-amd64, system fully awake throughout
0000:00:01.1 [1022:150a] rev 02, standalone WAVLINK 10 GbE adapter
This run covered one port. I did not apply the proposed patches.

FADT bit 14 (PCI_EXP_WAK) is 0 (checksum verified).
/proc/acpi/wakeup showed
  GPP0  S4  *enabled  pci:0000:00:01.1
  NHI0  S0  *enabled  pci:0000:c6:00.5

A static check of SSDT20 (checksum verified) shows GPP0._PRW
ending in Return (Package () { 0x1A, 0x04 }), consistent with
GPE 0x1A and S4. I did not invoke the method.

I set d3cold_allowed=3D0 with power/control=3Dauto and unplugged the
adapter. The baseline was 35 s after removal. Time zero is when I
first observed the same router authorized after reconnecting.

  Sample          State   wakeup_active_count  IRQ 31  gpe1A  gpe0A
  Detached        D3hot            7              3       7   6623
   +0.001 s       D3hot            8              3       8   6629
  +10.047 s       D3hot            8              3       8   6633
  +30.028 s       D3hot            8              3       8   6633
  +60.085 s       D3hot            8              3       8   6633

All samples showed runtime suspended. GPE 0x1A was enabled and
unmasked. The last detached counter sample at -30.783 s matched the
baseline. I cannot tell which device triggered 0x1A or whether PME
polling was active.

My D3cold wake helper skipped its config read at +15.303 s. I took
the requested 10 s sample and waited until 60 s before reading
config space to allow for a late resume. At +60.106 to +60.115 s
I ran

  lspci -A linux-sysfs -D -vvnn -s 0000:00:01.1

  Power Management version 3
  Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA =
PME(D0+,D1-,D2-,D3hot+,D3cold+)
  Status: D3 NoSoftRst- PME-Enable+ DSel=3D0 DScale=3D0 PME+
  RootCap: CRSVisible+
  RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna+ =
CRSVisible+
  RootSta: PME ReqID 0009, PMEStatus+ PMEPending-
  MSI: Enable+ Count=3D1/1 Maskable- 64bit+
  Address: 00000000fee00000 Data: 0000

At +65.174 s the port was still suspended in D3hot with no child.
The d3cold_allowed=3D1 write ran from +65.174513 to +65.618577 s.
The first sample after the write showed D0/active with no child.
At +65.821 s both the PCI bridge and the Marvell NIC [1d6a:04c0]
were present. Wired connectivity recovered. IRQ 31 stayed at 3.

I am excluding recovery after the write from the native hotplug
result because d3cold_allowed_store() calls pm_runtime_resume().
In my earlier D3cold test, enumeration followed a four-byte config
read. Here the port remained in D3hot for 5 s after lspci.

--
JC

-----Original Message-----
From: Marco Sousa <marcomsousa@gmail.com>=20
Sent: December 22, 2026 6:32 AM
To: jcurzone@gmail.com
Cc: superm1@kernel.org; Alexander.Kovacs@amd.com; lukas@wunner.de; =
westeri@kernel.org; mika.westerberg@linux.intel.com; =
bhelgaas@google.com; rafael@kernel.org; Shyam-sundar.S-k@amd.com; =
linux-usb@vger.kernel.org; linux-pci@vger.kernel.org; =
linux-pm@vger.kernel.org
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp =
hot-add causes D3cold->D0 failure and hard hang

Hi Joe,

On Fri, Dec 18, 2026 at 02:13:55AM -0500, Joe Curzone wrote:
> I can reproduce a similar USB4 hotplug failure on Strix Halo with a=20
> standalone Ethernet adapter. The laptop remained awake throughout. I=20
> have not tested the s2idle hang.
>
> Hardware and software
>
> ASUS ProArt PX13, Ryzen AI Max+ 395
> BIOS HN7306EAC.314
> Debian 13.8, kernel 7.3.4+deb13-amd64
> AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02 Wavlink USB4=20
> 10G Ethernet Adapter (0x25f, 0x342) Marvell 0000:03:00.0 [1d6a:04c0],=20
> atlantic
...
> Could you please include Strix Halo in the investigation and consider=20
> the awake hotplug failure independently of the suspend issue?
>
> Is there a proposed patch to test or a specific diagnostic trace that=20
> would help establish where the wake is lost?
>
> Please keep me on Cc, as I am not subscribed to the lists.

Thank you for this very clean reproduction on Strix Halo. This is a =
great data point: it confirms that the stuck-in-D3cold root port issue =
affects both Strix Point and Strix Halo ([1022:150a]), with standalone
USB4 PCIe endpoints (not just Thunderbolt docks), and breaks normal =
awake hotplug independently of s2idle (the mid-s2idle pciehp hard hang I =
hit is a downstream consequence of the same missed wake).

Quick recap of where the investigation stands (also tracked at
https://bugzilla.kernel.org/show_bug.cgi?id=3D222327):

- On my Strix Point system (ASUS UM5606WA, BIOS 321), FADT bit 14
  (PCIEXP_WAK) is 0 (Mario confirmed his Zen 5 machine also omits it),
  and testing Mario's PCIEXP_WAKE_STS patch (even with the FADT bit-14
  gate bypassed) showed PM1_STS[PCIEXP_WAKE_STS] never fired.
- In a D3hot vs D3cold test (setting d3cold_allowed=3D0 on =
0000:00:01.1),
  the port DID wake automatically after USB4 PCIe tunnel activation and
  enumerated the downstream devices, BUT:
  - Its native PCIe PME MSI IRQ count stayed 0,
  - ACPI GPE 0x1A stayed 0,
  - wakeup_active_count incremented (woken only by Linux's 1000 ms
    pci_pme_list_scan() software poller reading PMCSR.PME_Status),
  - lspci -vvnn -s 00:01.1 immediately afterward showed:
      RootCtl: ... PMEIntEna+ ...
      RootSta: PME ReqID 0009, PMEStatus+ PMEPending+
  So hardware IS asserting PME internally on 0000:00:01.1, but no wake
  interrupt (MSI, GPE 0x1A, or PCIEXP_WAKE_STS) ever fires while the
  root port is in D3; in default D3cold, pci_pme_list_scan() skips
  PCI_D3cold, leaving it stuck forever until something touches config
  space (like your 4-byte config read or lspci).

In the meantime, as a temporary workaround for unattended systems, a =
small udev rule triggered on SUBSYSTEM=3D=3D"thunderbolt", =
ACTION=3D=3D"add|change" that wakes 0000:00:01.1 (e.g. toggling =
power/control on->auto or reading config once the USB4 router is
authorized) reliably brings up the PCIe endpoint on hotplug and also =
avoids the s2idle hang.

Two quick diagnostics on your Strix Halo (BIOS HN7306EAC.314) would be =
very helpful to confirm it behaves identically to Strix Point:

1. Check whether FADT PCIEXP_WAK (bit 14) is also 0 on Strix Halo, and
   which GPE/wakeup entry GPP0 uses:

     sudo cp /sys/firmware/acpi/tables/FACP /tmp/facp.dat
     iasl -d /tmp/facp.dat
     grep -iE 'Flags|PCIEXP' /tmp/facp.dsl
     grep -E 'Device|GPP0|NHI0' /proc/acpi/wakeup

2. Run the same D3hot hotplug check (no reboot needed; avoid running
   lspci until the final step):

     echo 0 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed
     # Unplug the USB4 Ethernet adapter, wait ~30-40 s, then capture:
     cat /sys/bus/pci/devices/0000:00:01.1/power_state   # expect D3hot
     cat /sys/bus/pci/devices/0000:00:01.1/power/wakeup_active_count
     grep '0000:00:01.1' /proc/interrupts
     grep -v '^ *0 ' /sys/firmware/acpi/interrupts/gpe*
     cat /sys/firmware/acpi/interrupts/gpe1A
     # Replug the adapter, wait ~10 s, re-read the 5 lines above, THEN:
     LC_ALL=3DC sudo lspci -vvnn -s 00:01.1 | grep -A3 -E 'Power
Management|RootCtl|MSI:'
     # Restore default:
     echo 1 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed

   (Note: if gpe1A already fired earlier in the boot for an unrelated
   device like XHC3, pci_acpi_wake_dev() may have already cleared
   0000:00:01.1->pme_poll =3D false, so reporting the gpe1A count before
   and after is very useful.)

Mario, Alexander, Lukas, Mika: gentle ping now that we have an =
independent confirmation on Strix Halo (1022:150a rev 02) breaking awake =
USB4 hotplug as well. Any update from AMD's side on 1022:150a D3 PME =
wake routing (or Alexander's test)? If there is a v2 patch or a PCI =
quirk to test (e.g., preventing D3/D3cold on 1022:150a when FADT =
PCIEXP_WAK is clear, plus guarding pciehp_runtime_resume() during =
pci_pm_suspend()), both Strix Point and Strix Halo hardware are ready to =
test it.

Thanks,
Marco

