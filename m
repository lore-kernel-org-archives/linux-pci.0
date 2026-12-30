Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655839;
	b=V48QWNIVvS6m5i/g1qYRpAtXZkqBQod8H6cA9xMBCc3joFupZqV1lGKyqZaj0z9ts+Zf
	 KQvPJoFjcRYABCXqukN+9IvRcwlt/mDcjM+kZ4fnbWv/5dRsZDkR2gJoROj8ooxr+Aas0
	 tIbhYutgvD8Tyja2zoFHB7ZlLIEApeYnep1TVduXTt1Lok8hgOud9Hv1XfMr7hP8KwhHR
	 kLox78V+gh8GZDFDTSk+96ai8zXv6w0gW8dexLIYXmRyJCoi//2ziwdM8sgDR6HQdxHWA
	 pVOkD52f7lzrRhVYC7YbKT2grfVFk25KB4d5Weos49CsvIJaXGNzwNZJ446iMf/0F0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
	b=3vZgigsg02VpFOxKYnivZstyVQdD6YEp6OWjc71lzLnmDDaH6wJrBuHB6sqQiQAXvkPA
	 m2ryh0xtgAktWzaBgme3oEOZ3zU/o3LxOR1rBft4Nf8FuUBEIN9QmfWtSSnutD0L6HlJo
	 o2Pnk52AroSOkqTi111KFJ8CjZrCKt7mqk8+qHso7cXqw8a2BEm0p1hqUgqeeuDwtp/ln
	 mbCoQsw39TvhT+p4HU+FXr6/2V5X+Yxtho5PuM3LqGDWfkVP8G3J5vhP+S7IcxZnJRVf2
	 N1twYkc7jWChd+GLtO8OXwZq5mRxlTnk1RcA8MPfuzIDHjxWqUACALU6Ue6ThXy3R6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5k5MaVf;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E04606A31F
	for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 18:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5k5MaVf
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so67410815e9.2
        for <linux-pci@vger.kernel.org>; Wed, 30 Dec 2026 10:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655838; x=1799260638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
        b=b5k5MaVfnf93xaDwcWh58yyq1wKkbwY9iDzlKOU4Yl0uxg7VVFjzc3vBnjlW1FgW+J
         4NIuaRFNW/HynKKFKW9O1JxGy9+MwI0yMJefficCRsf8JefEoJ16rjV/uWIw8ZxbENTW
         bHPtTTcf4MmdZLv50bMvIo4oHzTYZ3LTt6/5REzzCUyhYOy2O4raT37hAa2OS91ppY7E
         yf23z6ER9mRNOnT8vL3+u5/BDWAbKoYlXQu8AOzrBK3WNUTsowGNHq5kHNUx1jgcQ658
         cH0XMbg3mFXeY4BKw6C1qoOUtC0vU09xy2vr0kNj4OjQeseuqImxGsI6I/4/+rIXRO2Z
         r1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655838; x=1799260638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
        b=ZKFw+/4rhOJXpRBI7nTckhLXKB9jShU21emeQeJSdVCnH0yFKywXnF4Y2FLQkA6UqQ
         4uSsZhZAvDp5xETRRP61wubS84Nntm5jigcgTkZqgPVLI8sncRtfbvcrFGVG4x48bInh
         6/NL5ugIq1gjLu7nsXwRdMOaZOjRqwov09GGP4Ni8eRTDUmWN0hcxdq2pWHgbfWYJeaL
         s/D1ta3FVvxfm0mO7+4S7g99MpBugfBZIq8YnOr4cuerxTrS6jQ841mesTooBf8s2vcp
         u8SH3E+PIy7TGP9bt2gJcWVpdcwznIib3bUXPnRNjVty8kVCaLDWugn3w6yhxEAtAxDe
         TPFg==
X-Gm-Message-State: AB4q+uHX8X4Jeh0VWifqmtGlmkVzPLUNeGxX4e5CGGmjWynorRrldRGZ
	SaeU5BHVw/uzT1gic/GSQ4U/cPJOx38l/5QBEV8+CCh6D/YDvBIKcFqc
X-Gm-Gg: AZFdTZdSySYti2KlLHksWhfi5AUR9y0fk+boQYBxhViJrvC/pBlvSEdniqj6MtlBL0m
	12BzAooGKD+RMTbmT0S3ukjgtgJU2UpmdrmEfAPTTl9+SOXlaSV4uICP88E7xp+H2sZ7SjJ4zf1
	gpXc68Sp7vao2f7MtwSJKvlzfNARmrvnqsxmqOKTjVesKyM08rOaQQ188BYgh1HYo4uCai8HCT4
	91Wye6BzweaTMVqIlbeyURd0YIU+8NcwmzTLF6N3izRYqRNv7yoxK4vOONE5gldAFzqA5Y+dLog
	wQYKCb4bIOgw+/AigKmCFPDIT6IchkLm4obcGXLYtS1kCYvyJwe/44jYfxnJcPMy+nPCrrizAke
	9Zu3eIIJG2Acz/WBJbRkf++jf7FlzMX0bQ/S/qc89ZU2Ik1A/put8IVkAlRG/0Z/wdj8J3NdI45
	q8tUQKjhr3vLX6COhFYC9UDuwnVXRELhu+alUxfzeKfpFWjylAw2tCUBGg3xw1X14ehDnYsDtMt
	xUBzuF+bv4JmIelyGb9AL5vut2aKmMMufQINeGrnU8PfaWP4c4xQWLDc7GtC/3xGYNDJ1gIm2d4
	8IMgRzykFllB6i4dRB1etDkGAttn9diJdiPRGIX7m4hxt9yxXp7VVf9BMow75PFxBnQNssYtKzd
	LybPtiavim6vEigms4a4MN1LyL5IYIuaOtoS2uxZ4y6s+UOW7NogXxqFILphRUQbACf8eCeU44g
	pdGvs8IOcGaIeVUKc=
X-Received: by 2002:a05:600c:4f88:b0:4bf:3c2f:a18c with SMTP id 5b1f17b1804b1-4bf3c2fab1fmr140527535e9.14.1798655837551;
        Wed, 30 Dec 2026 10:37:17 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:17 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH v2 0/4] PCI: acpiphp: Fix bridge window assignment on rescan
Date: Wed, 30 Dec 2026 19:37:00 +0100
Message-ID: <20261230183704.20702-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series fixes Thunderbolt 3 dock hotplug on a Dell XPS 15 9570
with an Alpine Ridge controller: the NHI behind the non-hotplug
bridge 03:00.0 was assigned a BAR inside system RAM
([mem 0x00100000-0x0013ffff]) and the thunderbolt driver failed to
probe, because acpiphp_native_scan_bridge() only assigned resources
below the bridge and never allocated or programmed the bridge's own
windows after they had been disabled as unused while the bridge was
empty.

Patch 1 is a prerequisite in PCI core resource assignment: do not
release bridge windows outside the hierarchy that the next
assignment round will reassign, so a failure to fit a bridge's own
window cannot tear down sibling subtrees.

Patch 2 switches acpiphp_native_scan_bridge() to
pci_assign_unassigned_bridge_resources(dev) and recurses
acpiphp_sanitize_bus() into dev->subordinate so children below the
bridge with failed assignment are removed before being added.

Patch 3 gates the assignment to bridges that actually need it
(window unassigned, new child discovered, or unassigned required
child resource), leaving already-active unchanged bridges alone.

Patch 4 holds the bridge resumed across the survey and assignment
to close a runtime-suspend race with bridge_d3.

Tested on Dell XPS 15 9570 with a ThinkPad Thunderbolt 3 Dock
(hotplug works, NHI probes, boltctl lists the dock).

Known limitation, pre-existing and not addressed here: bridges are
still assigned immediately in bus-list order inside the rescan loop
rather than two-phase by descending alignment; with two previously
empty bridges gaining children in a tight parent window this could
fragment alignment for a later sibling. I kept this out of this 
patch series to keep the change focused.

v2:
- Rebased on pci/next (resolves conflict with
  pci_bus_size_and_assign_resources()).
- Add prerequisite setup-bus guard (finding: parent-window release).
- Squash acpiphp_sanitize_bus() recursion into patch 2 (finding:
  reset child BARs below bridges).
- Gate assignment to bridges that need it (findings: disruption of
  active bridges, failed child BAR teardown).
- Hold bridge resumed across survey+assignment (finding: runtime
  suspend race).

Christoph Loy (4):
  PCI: Don't release windows outside the reassigned hierarchy
  PCI: hotplug: Assign bridge windows when rescanning non-hotplug
    bridges
  PCI: acpiphp: Only assign bridge resources when needed
  PCI: acpiphp: Hold bridge resumed during resource assignment

 drivers/pci/hotplug/acpiphp_glue.c | 118 ++++++++++++++++++++++++++++-
 drivers/pci/setup-bus.c            |  27 ++++++-
 2 files changed, 141 insertions(+), 4 deletions(-)

-- 
2.56.1
