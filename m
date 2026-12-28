Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425897;
	b=2Fm/wi7j8+JZ+xdKBfXXGatbyQ4ffJVJ+cASX1etjtmLLIE7YuucNq9gt1deGw2NxQoE
	 8Mg7P12+ZdQMvtAGQT4xgrm2xsfP7IzlJJXqDf5eJBFlZVVKsYf5E6FuenCG5uBk59eVI
	 klWZX6MgA12bICP1QjHMrWfuZY9YFTPw5pwfVxdcMzYg2cXSsj/HMBm9T8YymGxs2+DfV
	 VmYF5hHJrXRkSu+a6E95n8xpCNa62HhmffmPoWeRQ2pZ12P0vJf4TlqNDPtSFR5OItwUE
	 UpquqXg1xNJtxGF8TcdFixp5iPogFU9/T6I+HTisNCGJzwi84F4oo013gAxCajH291A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
	b=EVs67rFTtiBLjYdhEQjEJ06CdCZrdriwLgZvgiB6GxFs43FiWzcCpdnP5rYfT5fTIhBv
	 SMuJG4NQOLuWgnyvT0W0lK1j94CJy1nhnYLqECrf0gTlkrWVcQQCZddu3cSn6bp2Olmfz
	 jIYiLklJM/3f7hjmSnI4ArRQfu4RDMIqflDAwkUS8r58LAc7vSzV00yT1Jh9K6ajrF5gq
	 eJQwa91iN2hTTrF+QgOrwEjVJ8N9WQ9fxOPRDOYmupuPM10cttKZZzErOsneuA7zKT1b/
	 +ji0h+hCcYDhC7TG74FQbAccmhmoSL0irFflPLvAFFVVImavUhLGJsCVeN16M+/AdIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnxnjVHr;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074E8606A682
	for <linux-pci@vger.kernel.org>; Mon, 28 Dec 2026 02:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 074E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnxnjVHr
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc751eddf25so3469021a12.3
        for <linux-pci@vger.kernel.org>; Sun, 27 Dec 2026 18:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798425896; x=1799030696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
        b=ZnxnjVHr53XzYwqafvD3duRqauCgs3NCchXMRkUO4dEAagnf4Kk0U5Jvw+8Bfpymzz
         jlifIQYelzVDTtwmPiaHVSr2T74+k6yNZJGFSURklPe0duQzkYQhbPsoAGMXmPUCt1T4
         mXulNhD9PRYHZN68piHkNuhugTKXlN/lMmkE5yL2BO0fREv8mtznO4/w0Shaqe4YJvii
         cSNu0zJmNV9VNA9negaobmw7xJvPfyj3VOCVcJUXKmFeliBsX3SRnwKcEywTX3aKrFV9
         KOmKg66RpdTVCenf2yTGddrk0o75Vz2UXkPp12qo+JsSIsWIMLucrETUNq1gLybybZ3k
         MZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798425896; x=1799030696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
        b=xPD4vFntbhBsiajwj73VF/R+BEniwJeQYBRunyt/qDKawDv2IYtbt+mOGovzgqoMxs
         qAe0EFFLJyHvIfJ14sPxVnD7nUxiZeJ4E60io8qKrQOEbTOZr+tptEKE5o5Om+zIWBhb
         Khd+INs4Wqm/l85q+HNGNrW9ct2ycGqhtClyC05KkQdMGOJBz3FrbpaSuVaye3wwlkLB
         PdbVimygojZnbqvR/juSqlb69Q+5vWQbSfMzIjWqPkiomOSmN4+y1VjNhS9DfoJNtYiH
         76WWrjvcZ3z/BWihXgNSG3IuJjojdx9yvo52nMUensY7Q89L1N0BN4sDe3yvr6Ge5BGR
         KSRA==
X-Gm-Message-State: AB4q+uEvM1gsWBjP2q803v+MDz/gDoVS2tirryNlMkzAqW2QIX+V9ne+
	lRIZKDoNAZe+Vkt1I8H4JdqolPRolgQv8kPrVGZkms8o8sWoERIP2v3d
X-Gm-Gg: AZFdTZeiOFfBEI4y5lkdSZerMxWK9hEAZ2eh1K8yi60skn3+7pY/AOeOcTYfOiAEzIy
	gtM3CBhWtIDDc6/33u676dzcJJf8vLrEDdQceBbsn/48T51T8T+5MH/NhLAADLzWMzqFxo8K6MR
	M44l339uUo/HdeDnbdJKU+DnUoFqns/DzjYbq5o+xYcbmmPAF0XUPf9ODFTs8ijkhpd3Ngceg2C
	JB6ZQSNJ+ryAkc2XDrhMugpNmK9OhljiS6Mm0O0bQfFLViUXLdW4plzbSiZMsond4cFCorOPZnt
	UFzd4V4CoKSPteZ4J5Iza0Q0loI8mUaOpUM0rX86JP1haqpJe1B3JM3TtcdNxzb+pyEP5kuot80
	5ugFmAkWiESuDomCD7Q5bxpxkH+CU63bqeU/9g3o6T6aPF3d69rly6red2vCxUgPTgIyASxgA5M
	4PvV1g76wzc2U0dP3o8jdFeMvBtOOuwvWe4FfyKu7aLpA7dr7FLtgkb6ASk7EH3DDhV5SHZ98ND
	Y2IpRHHvkNeeIdmN0Ocu6chWQKriXgDI1YVeRbFuIdf1DxYE+lp2JcXddFe0Uk1pEriUmUTdR0a
	1dA0k9r6DPwzOmfwKVnwMryqEQfpXth+1aiyAOUF2oJJOeZjQ1ydRShOMC9O7z9iF34dEZF+pAe
	r+pzYZjb1SabSFg8kSPN7Hc+iXoiQyGpAteMAxIkTDPDB/x8gkfRAm3L2fg==
X-Received: by 2002:a17:90b:3c08:b0:3bb:c133:3f48 with SMTP id 98e67ed59e1d1-3bbc1333ff9mr15857045a91.50.1798425896184;
        Sun, 27 Dec 2026 18:44:56 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm18915732b3a.12.2026.12.27.18.44.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:44:55 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	Anthony Pighin <anthony.pighin@nokia.com>,
	Jesse Barnes <jbarnes@virtuousgeek.org>,
	Yinghai Lu <yinghai@kernel.org>,
	Alex Chiang <achiang@hp.com>,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH v3 16/16] PCI: Release only PCI resources when releasing a resource tree
Date: Sun, 27 Dec 2026 18:44:53 -0800
Message-Id: <20261228024453.89861-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026, Ilpo Järvinen wrote:

> pci_bridge_release_resources() and the BAR resize rollback release
> everything underneath a bridge window using release_child_resources().
> Releasing children does not differentiate between PCI resources and
> other resources, such as regions requested by a driver, so resources
> that are in use can be ripped out.

I ran into this with a failed SHPC hot-add in QEMU and tested the
series on that case.

Setup: QEMU 7.2, q35, x86-64 with KVM. pcie-root-port ->
pcie-pci-bridge -> pci-bridge with shpc=on (02:01.0) -> bus 03 with one
edu device at boot (BAR 0 is 1 MiB, no driver). The memory window of
02:01.0 is [mem 0xfe200000-0xfe3fffff] and has no room to grow, because
BAR 0 of 02:01.0 itself is at 0xfe400000. Then two hot-adds on bus 03:
an e1000e (fits, the driver binds, link up) and a second edu device
(does not fit).

On pci/next (82b2a2eebcde) the second hot-add gives:

  release child resource [mem 0xfe200000-0xfe2fffff]
  release child resource [mem 0xfe300000-0xfe31ffff]
  release child resource [mem 0xfe300000-0xfe31ffff]
  release child resource [mem 0xfe320000-0xfe33ffff]
  release child resource [mem 0xfe320000-0xfe33ffff]
  release child resource [mem 0xfe340000-0xfe343fff]
  release child resource [mem 0xfe340000-0xfe343fff]
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: releasing
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  e1000e 0000:03:02.0: BAR 0 [mem size 0x00020000]: can't assign; no space

The BARs of the e1000e and the regions of its driver are gone from
/proc/iomem and 02:01.0 is left without a memory window. Setting eth0
down and up after that gives "eth0: Hardware Error" and no carrier.

With v3 of this series (applied on ad6a20c6f7bd and merged into the
same pci/next, with one conflict in the #include lines of
drivers/pci/pci.h):

  e1000e 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe31ffff]: can't release; contains resources in use

The window and the BARs under it stay as they were, and eth0 still
comes up with carrier. Only the new edu device is left without BAR 0.

A second topology where the window can grow (one more pci-bridge with
mem-reserve=8M above the SHPC bridge, three edu devices) behaves as
before: the window grows from 2 to 3 MiB and all three BARs are
assigned.

Each case ran twice with the same result. A build of the series with
KASAN and lockdep reported nothing in these cases. The BAR resize
paths were not tested.

Tested-by: Yifan Feng <yifan.feng@bytedance.com>

One case is the same with and without the series, in case it is of
interest. With a second edu device in place of the e1000e, so that no
driver is bound on bus 03, the hot-add that does not fit still releases
the window and both assigned BARs, and nothing is assigned afterwards:

  pci 0000:03:01.0: BAR 0 [mem 0xfe200000-0xfe2fffff]: released
  pci 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space

Is that covered by your pending changes? I can test them with this
setup too.

The test scripts were written with the help of an AI coding assistant.

Thanks,
Yifan
