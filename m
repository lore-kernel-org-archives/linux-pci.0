Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680021;
	b=LM+lLqTclz8H+Qg2+/Ts2jvWEfTn5GjY8I63B4Tdq39J1yW5KFCyw0653w9BNZC1QdCY
	 pYlrMCqeYm7dTP2LO8ZlU6OZUrzM1wYdIcOIUipQtH2AzutkK2D0P+jy3dRGqu5VsvQJY
	 WCxB7YyJN5BynLykVl4ztErk3QjDUktg5RPBvVi8/RAgeVU7XR+1Ys+l1pEyEegxlp60h
	 5ZNnG2VkkNwZOunaI5Z6uyU4+uKgP8ffqQIi2AQrtV8OkFRHE81yNCc7Cfdz1ISObqk87
	 /s6KUkgiFVhpJFpLTYgI5uzOmzTWXWehN/T0puWfVtihMbbyNVRME5PlLCgPew9/iOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
	b=2FM/zYGRHmIycQPBPrVsvwCENHGsVTGwkSBDOvXqHpu1PTVYkpaXudqtUHyLg+ctcBhD
	 zW09gfx3Df0LbsdzKMZLo9/YdFPC7JCE2hc+Y6mauGBRpI+JZxg3/E16UHUvxMUgU/59D
	 /ODG0llJeMlOOlWVznraSyKZWdya4cWXslGRpm0YEj8D8/9fx+etEpAdOKgKfCWBGpWGY
	 4UZw4yUKYt5N08hEka5mJTUbaeRrvqCZFaAZLQES01d/sBoJGrxV0TjQQh5UCBOU3jp8v
	 w46cr1dOKJ31IP1Le7aK5/yf+Bm9Cd6lDOoDLMI81+y3d8iBrYAQX2T+tZ1Sa/XFTXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="icQAM/GQ";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F321606A6A0
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 21:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F321606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icQAM/GQ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so1742934a91.0
        for <linux-pci@vger.kernel.org>; Mon, 07 Dec 2026 13:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680020; x=1797284820; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=icQAM/GQnPoQQSit121SoGg+sN8PKkxR8sPiXn+KBVItZbsNkKyDmPf4VBOaCv+44K
         pyxhVt4L7rm4ixTmholRjlJzPjG4as5jUN0a0AqzCXT9hAfYp7Lf1rN8mbPIGd2Brd2i
         MObQYWc4VCfRMntD5DXwLtJIOJ4zIcO8rcI9slubxKLUiz7ZROaN+Wnf1Nbq6XKIjbsD
         XQDtQZqscXDAMCEar08qGeBIP+PtgCdUJCJVsZ/NDUeZ9n94P4WOgPRM5SKEaY7tQ2Cs
         chA9XKBd8I4StowH9JwjkWyhRBHgYxsJxiGjO9Jo/LdwFynEUeq9fkBqAZFw9p62qbd9
         o3uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680020; x=1797284820;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=0qLGQbG2Oe9wszgdex0WAjx7XO9D+9ybwwi0++cw854AsU4RcyC+Jxl8Z/wnjOuzxC
         AgmRUXOoJ6OXnPO1fHKEAywA6x64rkZVGppKYhGtAVHVc3nGJBLlU/uedV7FMRJij6Gl
         YEG6UWS6dnPKqFnqgSBbcRrzJBzxaLpz1loq2Cps2+zVVPXiB2saq/DehHJn1/m3YwIv
         SZLp9VZyujCenPfqir1wV9dkrAVsizzHWCDMEObKTU1Lhc037zeWeU28h3Pr3oUAB4tC
         0u21XCs1Yr4NmzzPffAoe5/lYJP2TFyHWU1hthoOWmGj2ORdM3AA1Fo9Y+FSqL4S+Ct4
         bDEg==
X-Forwarded-Encrypted: i=1; AL+hErHvAHpLhfd/ckNwoItsEpt2m7EebJ1M04TAVSLtJ8rMs/swHKCISXA+/CURYNA3aouNwL9yaLfQJHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsKpiB3YiDZRsaGXeL51l3E5/hEZjIV3/39Tm5J8KwGy4SogUR
	EvZiwp1YkxflEoBUT5v30Q9mb5BuUszEQV7T7Ye7HA/7mpq4gu0aYYQg
X-Gm-Gg: AZFdTZdg4KZFGWlmJuDbqIsF1BSwJZTZKY7K/yEZghlu6pBJlbgmxTUs5wHM0wIulzX
	Q/bPnYUtiTNGTQ+hcuIvVr16b7ltB5IFLKJGvsQ92TExtwkAexqxByi9A0rPaUYkiOLsE9EvkNv
	KnqoCvWk/xc0z7cVf91bgYXCrG6B26YIWtQuNnGQ4Xls67eZzRW/B9HPyW0DXLA3tx8EAs9WDpv
	KSmk8f7ZszFCWNiBtIkjTg3RLklnIrCkxCCsx2kVXG40A8x4RZ/xIKhgOdse1DC7t/QHG/6FOkz
	rs+AM5H1Cg3GMq8y58/3mhrpqq7E0K8tIIrwBOBYOouA3wjg0ou1kJkIzf+GgVnt+1m6XFzVOOL
	+nmqKmBsv9gQB6ZVrcU0Lt78k5U8wpwf2S41pdOXSPowIEytOcOa1s2ttfs3LUZamna+1dfGs2V
	6j5hg6qDE3g00bajtLAN3iFFub0GVgkc9uefR5JOrYLhyX0JpzunaEvgKLhNHuex8VFIuzl7OPp
	guzmFSa4QSoed/nsco6EryhhrgzLU8dkSxB6GJgRaaUqWkgJAj5Tv+o55jtHXppEQTt/2O0hdAC
	baHSUdmOVTF+LbtUr45XKUs3IyUn486pjY2HFYxnvMqsqo1iPju3nu0ZZqEFCHwkH0So26WUND2
	bgWsYq+E12bBR2mXFQ/ZnIMLJBKVUnYP0Jg==
X-Received: by 2002:a17:90b:4490:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b5e0626070mr10387798a91.44.1796680020498;
        Mon, 07 Dec 2026 13:47:00 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm3185690b3a.11.2026.12.07.13.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:59 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:46:59 +0000
Message-Id: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <gregkh@linuxfoundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
In-Reply-To: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 7, 2026 at 1:21 PM Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> This looks interesting, but does bpf really have to have this
> disgusting pattern where you have typeless initializers?
>
> It's not the 80's any more. We use proper types. Why can't bpf structs do it?
>
> Having to cast to 'void *' is a sign o fa design problem. Could
> whatever design that forces this be improved on?

tbh that 'void *' cast wasn't on my radar as something to fix,
since the verifier does full type check of bpf prog args vs what struct-ops
declares as an interface in the kernel, so compiler cast like 'void *'
are there just to shut up C compiler.

The underlying reason for the cast is now historical.

BPF ISA used to have 5 args max, but struct-ops needed 6+ args,
so bpf trampoline saves all args on the stack and bpf prog gets
a pointer to them.

So BPF_PROG() macro hides it from humans, but not from the compiler.

  int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

is really

  int igb_poll(unsigned long long *ctx)
  {
          return ____igb_poll(ctx, ctx[0], ctx[1]);
  }

and igb_poll() doesn't match .poll in struct bpf_nic_ops. Hence the cast.

As a stopgap we can add a macro like 

  #define BPF_NIC_OP(name, args...)                                     \
  __prog_##name(unsigned long long *ctx) asm(#name);                    \
  typeof(__prog_##name(0)) name(args);                                  \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args);                          \
  typeof(__prog_##name(0)) __prog_##name(unsigned long long *ctx)       \
  {                                                                     \
          _Pragma("GCC diagnostic push")                                \
          _Pragma("GCC diagnostic ignored \"-Wint-conversion\"")        \
          return ____##name(___bpf_ctx_cast(args));                     \
          _Pragma("GCC diagnostic pop")                                 \
  }                                                                     \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args)


and the casts will be gone:

  -int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
  +int BPF_NIC_OP(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

  -       .poll           = (void *)igb_poll,
  +       .poll           = igb_poll,

but I suspect you won't like it and I don't like it either.

Now BPF has support for 6+ arguments. So both bpf trampoline and
struct_ops can be redesigned to pass arguments in a natural way.
Then the prog will be a normal C function without macros and casts:

  SEC("struct_ops")
  int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)

This might improve performance too, since copy to stack
will be gone and the cost of bpf trampoline and calling from
kernel into bpf via struct-ops will be lower.

I'll start on that. That was a good nudge.

