Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796983010;
	b=mvAEKzz7TyiDVyjdifkNvldfVTNfCpWInLKyHLmE4Q3ifC1qgGRegsnjI+Z3UQ0a2wl1
	 XSN+Gn6GsG4qKrUf/zLZ4rUc4OiPCivkGcfmbqSuv1rP3xjZg6VnQB8T1MjVh9wVasq5i
	 k4x0hyqpGsTzTztpIQ1Jb3QhxBiigPsV5qwgZlhns6ldzRVNKAF4FcIz+VBDfk7hHgpxB
	 TSbyfRTjj7T7NcpgLUNCuK2JFB/8UhejIDmo5ascyGNEt2NgEnrtANaHQ4lNkGWKLWdtj
	 /0DE+p+D59aVOmhNvE51cHCpi5a7ZGX1LnWMqEfKLkcI76XlZ6jdou+diJ9ikIvPNFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
	b=H0d+UXIwmYA8dOO5GE0fDS2wWpnzbJyJmq1bAVoXR7XuaqRYoUGHPSQd7ruBtPN7uYAA
	 ifD+z1H0Evhm9hfTlmEksIQvsOu04mK2y342SWxidFiZdKI+B3k+ZMA4PR4AdRcKnAgTu
	 CZNVS7ZJ4faiksshsjhf5Un7mNgV+e+d3va1GrId3YsyaAVi4BZDjM7gozmTIQcU3nYG4
	 zusSTaRq5xh21Gd2H41Hynq9upinIF1U97iIn/Vg407v77wjLXtO3HayPBhtKpA45PTrp
	 Uxq2TCFxsFHIWIuyh5w43EAzcKW4tsGNezXHcDnSCxkBIvAl9HVAfx0Zgf2eHY/tJmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ43tWQw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5681D606A682
	for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 09:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5681D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ43tWQw
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db89857abso835989d50.0
        for <linux-pci@vger.kernel.org>; Fri, 11 Dec 2026 01:56:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796983009; cv=none;
        d=google.com; s=arc-20260327;
        b=FrkUmhIKp+G8JlLFW9DKrewjoiq1xGBxio5UrteF6gnrt4IHYsJynVTy14+id/Iha/
         7t5t/vPUsF3p/mHmfdrVNZKAHRY7fh0Ar8aTGePzWGyQm3xWN7zn5AxgH/QX1eDdxNbb
         5KY3bGdae7TrY7ls6b+1K57D9GRpn6p5A1nCvPAmFO3yWRM9sXU8Wpo/XrDOY8OFwlze
         qBxOYmnlmuuKY0bl8p1etH7z6D/wwEPmi4ZDbzXPUi4v3B09V6Yx9kbiIpGjYZkNiV96
         bfLY7rjMICq3Qx12HwGSf1bEj+GzVdzbaiRIMttV4fADO1jACKAWR0Y4tCRv4igOMEdz
         unuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
        fh=8lcFZhzm5UjHin+P+C9wWXOw6xfCrHIkfkh80XotNWY=;
        b=eS62Xfi97pxsA0ytFiPVP1Or03ct3OiynL9piYHyGiYOEcQO9I2WcmVCmmAVDx24qY
         sl3TP5iTOJGIjxyeIjEN5xVlY4j0TxTgp4UelsNnnaVMdc5EG+nsWrDf+kImFB1heimy
         DTV06jCyK1/ugTvvnEBFUVzXxHD5EUSxpDEBbPhmtkrQMYWFeNP5ZCYmLCJsJ16Ewh4R
         bQk+gfBSMMgbSvQv6dwrmf+gLtds6NAyy7D4AkDrUwl+ybtcRxsuIByqY/g5Y0VzHu/N
         Zihg8M5WbpfwFD0TGythBuIfigdxJNfFPWCVR6cNSZ4nJ48Ru4cOdkdSMAE+dTJPbvBD
         YDIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796983009; x=1797587809; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
        b=SJ43tWQwIg8Zkicsc+azME1oKn1kaSfO4k9JusoK/BUo84sfgJTC+Il/N3cWS7T29z
         2i1AiA0nd813wgQiaCQnqbOkoE4m/946kpwVPa+R7R7aaDfyzuatpiLCwKZBHXryQL5L
         PH1lnyrEg5sYpktHNLqX46xX6sa+jR3/XYevS4u7q8ACRjdJ8yI8QdenBjrkpqLCUwxU
         kKVxh5Ahgah4TUMWseQBGnCryIvIJmeOkOo8rrg1dz7YZPnDfGZNFEFQ8Ncdzs6IUuJW
         CF0JOSCd6C4TtSh3Z1v6yIh8cWZ+jTXoenCZ3uI7G3tgGhUcjql6mtur6P8ShqH0bR82
         hfCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796983009; x=1797587809;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dW6KjQFAruwGq/Z07W4hiNUCZ7/3P3cYmyA+ahibgyM=;
        b=gEhXIdFuU1O4nddyYCH8PRXlDk3ysHqainVZKvTMjl681nbK8VmT0V73Dj4dpj43D2
         KWW/4zSZD0HdUpyc0fIOx2ZpRMtT18nHW8caFVjMc0CPWiobHg6ucW+opIHsjUgrd/ri
         CIq9PSDxuq8ptgAoXg2hHNMnnb0YpvbB68xY28xYAcaVIFPQIoaWeEAN11zngcSCUQhx
         wvExLMfoVHehBTkFvYY2ZAFUqbrErrl7d69fCk18vY7aETE6gi4OoK+v4QSvc8vMSsDy
         e05yskHY+peCRwf9Cbz/WP48ayxOo615mUWcx/c6G6eojxHC5wxchGXPZEPmguEXZVYA
         DqrQ==
X-Gm-Message-State: APuU4Z+yrWZoOm78m6Tfo0oX6GtAhIKhW2TgAI21rELsALEci+ObMXKw
	RBmRgrQtCpjU/QUajRTIbja9p25IKrLlKpttIOlyjSoZcbsYGzhh5FeXeiNiOFlWa9mCjS0MmOA
	HiAdVyabeQGmHAelHY53r56kWXDkJc5krvoWL
X-Gm-Gg: AZFdTZdh5XMXHPALqQMkfpZZzhrOp7xdWwdPsJPhOsGVFgTMrzs0xNGyIfLyXkySYjB
	kd30KIHcb84IXaVp7ePNKEaCBBibuff4XXqw0owNdBQ3MpUxUzlZPAwwLWI6OUN8pFx3gz1ytOm
	+75j7oFmhqpU9TqYtTyRgcGa0MizcdwHbfNOQ2TFzfmsW+sTO4MEIilGlP3UtSRkJv8KNeLM4Ey
	KMcpiq25heHF3RhIzNOc/Q8+LH76AoxzdxdWZgELY9fri7p/Mb2saxAwIXhHNQrZDmm6DrTIQ31
	0ElD+OxQ3hcvK4ahTSXQo5WpwTicGWFT188sSGCFWeBx5Jg2eiiounLIP1/IN3bn2BDAUWza32N
	wW/ZejhMQP6Rv3W0NWShBYwajni2UmOtkrNKjE9JzhtULQwkXWfgwfU4KQpMTARRHVa8=
X-Received: by 2002:a05:690e:b8a:b0:67e:5eb:5ce1 with SMTP id
 956f58d0204a3-680501af4afmr934301d50.145.1796983009178; Fri, 11 Dec 2026
 01:56:49 -0800 (PST)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davide Antonica <davide.antonica@gmail.com>
Date: Fri, 11 Dec 2026 10:56:37 +0100
X-Gm-Features: Aa3M54oAZzpFKZOVaR3_rEa1ZkwClBQHCj26k225uzDxiU8iB2VYkwvt3-i3yUo
Message-ID: <CAHhTD-K3_DABnPULRH4dM_EvGRDdgTCpG1BHQeStkpHr3UQOFA@mail.gmail.com>
Subject: Intel BE200 not enumerated behind AMD 400 series chipset when
 Extended Tags are enabled
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, Emmanuel Grumbach <emmanuel.grumbach@intel.com>, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On an ASUS PRIME B450-PLUS, Linux never enumerates the Intel BE200 Wi-Fi
function [8086:272b]. Its USB Bluetooth function works, and Wi-Fi works
under Windows on the same machine.

Keeping Extended Tags disabled on the chipset path fixes it.

Hardware:
  ASUS PRIME B450-PLUS, BIOS 4645 (01/05/2026), Ryzen 7 5700X3D

Topology:
  00:01.3 [1022:1483] Root Port
   02:00.2 [1022:43c6] 400 Series switch upstream port
    03:01.0 [1022:43c7] switch downstream port, link up at 5GT/s x1
     05:00.0 BE200 [8086:272b], missing

Firmware leaves Extended Tags disabled on these three bridges. Linux logs
"enabling Extended Tags" for each of them before scanning bus 05. The
config read of 05:00.0 then returns 0xffffffff, although 03:01.0 reports
DLActive+.

I tested 7.2.7 plus a local header fixup on 1022:43c6/43c7. It clears the
selected DevCtl bits on the switch ports and their Root Port before the
child buses are scanned. Same kernel binary, one boot per setting, powered
off in between:

  cleared bits                 DevCtl            05:00.0
  none                         0x2910            not found (0xffffffff)
  Relaxed Ordering, No Snoop   0x2910 -> 0x2100  not found (0xffffffff)
  Extended Tags                0x2910 -> 0x2810  found, Wi-Fi works
  all three                    0x2910 -> 0x2000  found, Wi-Fi works

So this looks different from the NoSnoop/Relaxed Ordering issue addressed
in "PCI: Disable NoSnoop and Relaxed ordering for Intel wireless BE200":
https://lore.kernel.org/all/20260621065451.21650-1-emmanuel.grumbach@intel.com

A quirk keyed on 8086:272b cannot help here, because the device ID is never
read. quirk_no_ext_tags() on the chipset switch (1022:43c6) might be an
option, but it would disable Extended Tags for the whole host bridge,
including the GPU, and I have not tested it. I also don't know whether the
switch or the BE200 is at fault, or whether clearing the bit on the Root
Port alone would be enough.

What would be the preferred way to handle this? I can test patches and
provide full dmesg and lspci -vv output.

Disclosure: this was done with the help of Claude (Anthropic's AI assistant).
It did the log analysis and wrote the local test fixup and this report. I ran
the test boots on my own machine.

Thanks,
Davide Antonica
