Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939103;
	b=p2uXptCZsBEOmMD2Qe5N0EO5ED/2d6g81IsK/7H3+PvXmqUEg6jcwrRWcEJNtPlTmDBq
	 UQ8CcsxW3zjfl794qW/hE7E7cpVYS0LVdnZapxE3TASbMEvxTGDlHhykWy5FKMrNcDM3w
	 9Jut+Tv8t6IG39IcaOPDmJmch4rCTupS25BRfAPlUys5CseUwjhZFmTAC0KBAyQDksIgP
	 IHkKAwi4U55+/+Vw5kBPPDpDzWgTgbKPsbhtY+NG2npZWy4ba7meVb4SEVic9oTHuARDX
	 io5ksGaPcqe6hvngsgbLqHY4/s11jJeGM+CwhpZY+p+EwnlayL7ikxdfhFXNuUuTeZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
	b=Xp3shUlDa6aJ79YJAV4WQvL0VtyNBzPo/V8KPNufu2ybpu2OrNdkxcFTVWCTunFq0iTh
	 lLv1BPqSF9Q27RdfIePG6cSuXNEDmPLWSEAQNasjLnc8L1FdslQVdIk+FjwZBy2n8EbrQ
	 ZrBRvNwhQWllrU6AVRSJzIf2B+OaEpdLH7mOSr5OQdTEz4UG7I3bL1o7igFguEfY8InPW
	 sD3XBANGLE7M4O+J+J5Ee4LKmAFs2at8/hIceQwe37g0UswYL4N9cVLwP0UdBBBSEx//J
	 gxlZ0+CaSZ0fyWzYHjYzUZor0cY1TTZMy+yYWoxpW4IdBFyvbPVkX1rSLdkjo4lSmug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUj3Q5Zu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F349606A31A
	for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 11:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F349606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUj3Q5Zu
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so869422a12.2
        for <linux-pci@vger.kernel.org>; Tue, 22 Dec 2026 03:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939102; cv=none;
        d=google.com; s=arc-20260327;
        b=NsTl7S2413AYeI0kXLSklblD3XAELlMEaG/rXgPkYyUSHqUKGym5fN9FoEiEDVp5uO
         jaqDYJm2ohx6QDL0ZXM/DaaCwrQhbswglsc0mOeYXsIAQid9SnwY0mpGP5B5+utExFdD
         kjROYKg2nOwyxlY4YzjGEXcYh5/6vvauwbRI+7ZTGZc5JwIwMTGgkjbJpfwk5JTGXLxo
         6nO5kVhlt6IYshO6LA8rNQc8t9EWFgq/E7IdeHwFO8Xfdfrby5GRfP6GhQDzjv+TrPFl
         wycKAfclzEooNcvRYO2jHq9bauuVt532laa/uJT6t9HHNdwiKjjGBXqIrF1C6jZsQ1dG
         wOrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        fh=dWz/7e2o+kJENxZYRukAWvGVb/ON+RpNt9zsQcx3MkA=;
        b=a/excn+tCeYwlhJwPlFQwFCazL7NVR3l4s4bhaV/yHC1ZlY8wgYUACZTkWb1LQNcF/
         xyB0RU18sGtv9zck4NZpUcooWMse/q99dFklTMIdjZb4Uv1NWsnByT1nNk6cfnPquFzn
         hGhi53fP4cyTROOJdIMOio8qTk2Pj02gigJM/AZtzPkiJWml77RAVngo6cyFdf2HnMJY
         ir6BWFajWCxzMS4fl/xyB2yeOKus5SLTPefvHhUR67bmUhUrITUEBYgoMKws+GNynvmh
         9k+futwN+qnokB8bmBydDQjgzK9xtqaIDU3a3wmMOYIHbGM+qd6sxgripOKDvGwhopDB
         DDNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939102; x=1798543902; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        b=cUj3Q5ZuMB3xmMfpxHtIaOBDfOyXk6WJ/5BVepOaIo817K6JPMeXRDHyvNeh3k/twi
         tlqbwDARH18ueFfplskE9c/wG2FtaX7r2URMPVAp1tvWFSy/2Ej+zsSGxsj3nwlaf7Zj
         NTeSVxJnzem8+xwIBqjjeEHAjDR6kKnkG0JZGWZbulQl1ZQd2Vvr0TYtNw7diBCM76LU
         c0dpJ99eAt9WDSi88ZFIXfRgkqFm9rS0A2/aBzhSsno3X7paE6RA4L9mp11YVkSNA/OH
         UUEe4WWs4JVnNEpjnbuhsjBto9EVx7EW+sfM2vJh+SJotyY3luwRD8ZALtkXAtDO1NqY
         E+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939102; x=1798543902;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oPH6AeOqeeWKcKWKMvKLz2kcmkw7XvG9HeUWq3EYjLo=;
        b=h3RQiJjeeVw9cHGaRkOJZ1rEWnnXtogWHc0kLQrN2R2mKOgXdQqvHF3+NaG7IASRUn
         kAqtJvCvTyFp1oTTJhJFMJjlon7ZXrMuW942m1OnbGxSvNnHJeZNxfkRM/eQ7hssRZb8
         Jf4jKKAqdDEKAllvaXA8cdB6LNTj3f2XGDlO5eft7OiQXUf/iwQX5O2OXhA/GWgRVXbr
         aWZxDf9UKeeQ93b1wDh63ODIm2YlTEkVSdMWCkQFJCTyxt2rPCPr0Tor7Vny0mrGTgVb
         VqoIe7CMXPnCVXXIbcANbEJVQ9BnLQiIzndv0Jo8PMglw6CkJdOn9Ad0T8MHgVvum0TB
         qenw==
X-Forwarded-Encrypted: i=1; AL+hErGYCReZe6e2YWyWeG2pAkr4Gp7t+zaPQTIbcdiRiyUw8XJv9NmYKl21816XJmwoE/UAk5z7nzFHl/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjjtFpfn3IrN3RSh6HYNEXEw9oCkSlhr2s4W85wimjg3IQQeHW
	cluKf4AdZO2J4MWG1xEZ4tK8n0GUK3sbYbU/fAcke4dxk1SQzPHOioOXnvqo5n5lJfLGHNUlvoK
	78FHFCCUdPdzWRBbcg01JIDSPhmGrtDk=
X-Gm-Gg: AZFdTZev1gwtUVZi6VORSBRb3MUobb6gCAolvNz31Z5bPTcIcrUmJx77iV4evrmOtGh
	TVogal1ZVCr2CKVTvMWc7GUuVRS2K6C1A2VYENWETTi2fqnp5TpGI29TP+XEjU9ofvZigzKCmZe
	TkR4+0aWxSwOfbZKLRqkTH8Ds48wWqDTuVqG15hpSdA3HVGiI2tBJcQZP/xyP8Bwkuc5Rrd6OU1
	RzF/lNNz15slLbxkXXAdCeC1mjDfRoZyadmdDYKZ70rNi2GNaSDGMQEAm1Aj8Pa65hNb6OfEKL+
	BF8YDJjIPYFEcP8QUEO3OR3m2szgafXF55KFIxnbCBczQ0Sy78Q/5/2pzZm8pBI/QWWlFOFQtC8
	WcpQ+AHWEoz5ZvrC2grztO5mBU2GEhuLn7NS2hLdbelugnQoYZ0LhvO4mf20y65aFiflvfYoy8h
	Z+/qRMxQZl16swUd8ee+y5/lzA4lZgeNDodBvhtMVcGvqmjR0=
X-Received: by 2002:a05:6402:2b85:b0:6d2:303d:6dad with SMTP id
 4fb4d7f45d1cf-6d2ff301feemr1169478a12.21.1797939101420; Tue, 22 Dec 2026
 03:31:41 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 03:31:40 -0800
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
References: <!&!AAAAAAAAAAAuAAAAAAAAAId96PUQs1hJnXF6ORZSDyIBAMO2jhD3dRHOtM0AqgC7tuYAAAAAAA4AABAAAACGgAs7uHMuQoPHVVNZl55KAQAAAAA=@gmail.com>
Date: Tue, 22 Dec 2026 03:31:40 -0800
X-Gm-Features: Aa3M54pkZtw8bpfa1hdjH2OlxXtuMBnIo3euOAHZyBMsAILV3XU5AUn0rnq2QqE
Message-ID: <CAHRsBfaCZtrPNnDrofBX2gHLiY0q2_f++_cwji5ZCTCja-7Y3w@mail.gmail.com>
Subject: Re: [BUG] AMD Strix Point USB4 (1022:150a): mid-s2idle pciehp hot-add
 causes D3cold->D0 failure and hard hang
To: jcurzone@gmail.com
Cc: superm1@kernel.org, Alexander.Kovacs@amd.com, lukas@wunner.de, 
	westeri@kernel.org, mika.westerberg@linux.intel.com, bhelgaas@google.com, 
	rafael@kernel.org, Shyam-sundar.S-k@amd.com, linux-usb@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Joe,

On Fri, Dec 18, 2026 at 02:13:55AM -0500, Joe Curzone wrote:
> I can reproduce a similar USB4 hotplug failure on Strix Halo
> with a standalone Ethernet adapter. The laptop remained awake
> throughout. I have not tested the s2idle hang.
>
> Hardware and software
>
> ASUS ProArt PX13, Ryzen AI Max+ 395
> BIOS HN7306EAC.314
> Debian 13.8, kernel 7.3.4+deb13-amd64
> AMD USB4 PCIe root port 0000:00:01.1 [1022:150a] rev 02
> Wavlink USB4 10G Ethernet Adapter (0x25f, 0x342)
> Marvell 0000:03:00.0 [1d6a:04c0], atlantic
...
> Could you please include Strix Halo in the investigation and
> consider the awake hotplug failure independently of the
> suspend issue?
>
> Is there a proposed patch to test or a specific diagnostic
> trace that would help establish where the wake is lost?
>
> Please keep me on Cc, as I am not subscribed to the lists.

Thank you for this very clean reproduction on Strix Halo. This is a
great data point: it confirms that the stuck-in-D3cold root port issue
affects both Strix Point and Strix Halo ([1022:150a]), with standalone
USB4 PCIe endpoints (not just Thunderbolt docks), and breaks normal
awake hotplug independently of s2idle (the mid-s2idle pciehp hard hang
I hit is a downstream consequence of the same missed wake).

Quick recap of where the investigation stands (also tracked at
https://bugzilla.kernel.org/show_bug.cgi?id=222327):

- On my Strix Point system (ASUS UM5606WA, BIOS 321), FADT bit 14
  (PCIEXP_WAK) is 0 (Mario confirmed his Zen 5 machine also omits it),
  and testing Mario's PCIEXP_WAKE_STS patch (even with the FADT bit-14
  gate bypassed) showed PM1_STS[PCIEXP_WAKE_STS] never fired.
- In a D3hot vs D3cold test (setting d3cold_allowed=0 on 0000:00:01.1),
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

In the meantime, as a temporary workaround for unattended systems, a
small udev rule triggered on SUBSYSTEM=="thunderbolt",
ACTION=="add|change" that wakes 0000:00:01.1 (e.g. toggling
power/control on->auto or reading config once the USB4 router is
authorized) reliably brings up the PCIe endpoint on hotplug and also
avoids the s2idle hang.

Two quick diagnostics on your Strix Halo (BIOS HN7306EAC.314) would be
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
     LC_ALL=C sudo lspci -vvnn -s 00:01.1 | grep -A3 -E 'Power
Management|RootCtl|MSI:'
     # Restore default:
     echo 1 | sudo tee /sys/bus/pci/devices/0000:00:01.1/d3cold_allowed

   (Note: if gpe1A already fired earlier in the boot for an unrelated
   device like XHC3, pci_acpi_wake_dev() may have already cleared
   0000:00:01.1->pme_poll = false, so reporting the gpe1A count before
   and after is very useful.)

Mario, Alexander, Lukas, Mika: gentle ping now that we have an
independent confirmation on Strix Halo (1022:150a rev 02) breaking
awake USB4 hotplug as well. Any update from AMD's side on 1022:150a D3
PME wake routing (or Alexander's test)? If there is a v2 patch or a
PCI quirk to test (e.g., preventing D3/D3cold on 1022:150a when FADT
PCIEXP_WAK is clear, plus guarding pciehp_runtime_resume() during
pci_pm_suspend()), both Strix Point and Strix Halo hardware are ready
to test it.

Thanks,
Marco
