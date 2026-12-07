Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611140;
	b=vCelNnkSDk3Wdie/V7wy+l6fRht0VRRZhg+8hO8AdGmu4EF9wgSEqKO+E99hFepZsYX5
	 aGnAdfLBpN2koJF0gjHhDupaXwbsVxipu1NIRN+lGZYRUZpoCgCrzneThVonl+/A03rl5
	 loH+oKHCFYcRmLXYNH24bmOd+FZxJNsICH0pzRa0uUr6ThBqkSG09s2q57D2LumzNvx3Y
	 aHcPj3wihTTjgW5EvCiiqxnuRDgoT3cB0Umj+0xSC8H+2hRYfiBDNestLNQnoa1MdsAza
	 YnpM3ItXT+UKuINPDlgY2cyx+nH42KU5c5XBzYy9gsr68CghBvOIx+xlh2h3Kg2S3eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611140;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Content-Type:
	 X-Lms-Return-Path:From:Message-Id:Content-Transfer-Encoding:
	 User-Agent:To:Cc:Date:References:X-Original-From:Subject:
	 Mime-Version;
	bh=A76F+Ouoa2cQ0OBmkTAP5db1n9EuCjTZhRsdW2RZJEI=;
	b=fCHMT9t0zwhJToVqXpNgLf9zyZtphycPKwzINnUaJ3kBkH8GsI3ZEY3bAmPkgLo+0wBS
	 hvti93Yi0hacRG0A3gd5nz3raMCDWsmFd9qpPJ6ZY6I4qtnXylEtxnnj5Y+s6KfT04VEI
	 r3I3remMXOuOgtEjBDYKFVF6uUS7XzBTON3+Tdw2Ab5OQmzM9ALM6thSIwM/Dr1bFze2p
	 ptmvbNut5x7q5DdU36g0LhK57ZlYDGGZkiUOrglLhGSk6P6ozoA1uZArXfi4WOZmGt38Z
	 tipt1Ms+l3y8D/tDedmPjwxpcPlj1ZvmwZHAAbEMLKdZuJVQcd3ij2FN8G5uJG/VhrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=oDjlLdjd;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE9D606A31F
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 02:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=oDjlLdjd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796611133; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=A76F+Ouoa2cQ0OBmkTAP5db1n9EuCjTZhRsdW2RZJEI=;
 b=oDjlLdjdUd0oGuZcYSDNZLkzabT1Q+kVh6XITAdiDG9jzs67ivZPHDMS/VOGEM4CForQ0s
 9BIvJp4ROBYc/wjw6RdZFV1Uo8qrGxWH66jS5kFFTJFnp1JyPMamGeCL0uEYkmfzD3KRYf
 gZ/eUD5XibhpYGqxXYC1olMDv7nuepp45ddK/RGs9KgH6n69mCf6CS5fyV17gEj4gQc5vy
 oEn8yWb3OPsJNkU6mL3BF+NeEWD3bkIM7fAU4rYL/FY0Pw12vHvzodUHHHJG5BhwWPMOMY
 G7OSgi6E1RTZRocWnbeZmOr2xgDpqOy4lbMUMHYewCiB7l+UETBe/s3hf2+Jmw==
In-Reply-To: <20261206230647.GA1285005@bhelgaas>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b161c3b+ea257e+vger.kernel.org+zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <e70db529-1b80-492a-80ee-8b2c80de4e4c@bytedance.com>
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird
To: "Bjorn Helgaas" <helgaas@kernel.org>
Cc: "Bjorn Helgaas" <bhelgaas@google.com>, <linux-pci@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Date: Mon, 7 Dec 2026 10:38:39 +0800
References: <20261206230647.GA1285005@bhelgaas>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Subject: Re: [PATCH v2] PCI/VGA: Serialize per-file resource counters and target publication
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Hi Bjorn,

On 12/7/26 7:06 AM, Bjorn Helgaas wrote:
>    In vga_arb_write(), concurrent 'unlock' on the same client can both
>    pass the zero check and underflow io_cnt or mem_cnt.
Yes, that's accurate. Here, "client" refers to a single open instance
of /dev/vga_arbiter. Please feel free to use your wording in the
commit message.

Thanks,
Gongyi
